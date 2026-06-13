begin;

create extension if not exists pgcrypto;

alter table users add column if not exists role varchar(20) not null default 'user';
alter table users add column if not exists profile_image text;
alter table coin_assets add column if not exists icon_url text;

insert into coin_assets (symbol, name, coingecko_id, icon_url, chain, decimals, icon_color)
values
  ('ETH', 'Ethereum', 'ethereum', '/coin-icons/eth.svg', 'ethereum', 18, '#627eea'),
  ('BTC', 'Bitcoin', 'bitcoin', '/coin-icons/btc.svg', 'bitcoin', 8, '#f7931a'),
  ('USDC', 'USD Coin', 'usd-coin', '/coin-icons/usdc.svg', 'ethereum', 6, '#2775ca'),
  ('DAI', 'Dai', 'dai', '/coin-icons/dai.svg', 'ethereum', 18, '#f5ac37'),
  ('BNB', 'BNB', 'binancecoin', '/coin-icons/bnb.svg', 'bnb-chain', 18, '#f3ba2f'),
  ('MATIC', 'Polygon', 'matic-network', '/coin-icons/matic.svg', 'polygon', 18, '#8247e5'),
  ('SOL', 'Solana', 'solana', '/coin-icons/sol.svg', 'solana', 9, '#14f195')
on conflict (symbol) do update set
  name = excluded.name,
  coingecko_id = excluded.coingecko_id,
  icon_url = excluded.icon_url,
  chain = excluded.chain,
  decimals = excluded.decimals,
  icon_color = excluded.icon_color,
  is_active = true;

insert into tracked_coins (symbol, name, coingecko_id, is_active)
values
  ('ETH', 'Ethereum', 'ethereum', true),
  ('BTC', 'Bitcoin', 'bitcoin', true),
  ('USDC', 'USD Coin', 'usd-coin', true),
  ('USDT', 'Tether', 'tether', true),
  ('DAI', 'Dai', 'dai', true),
  ('BNB', 'BNB', 'binancecoin', true),
  ('SOL', 'Solana', 'solana', true),
  ('MATIC', 'Polygon', 'matic-network', true),
  ('XRP', 'XRP', 'ripple', true),
  ('ADA', 'Cardano', 'cardano', true)
on conflict (symbol) do update set
  name = excluded.name,
  coingecko_id = excluded.coingecko_id,
  is_active = true,
  updated_at = now();

delete from block_transactions
where block_id in (
  select id from mined_blocks
  where miner_user_id in (
    '99999999-9999-4999-8999-999999999999',
    '11111111-1111-4111-8111-111111111111',
    '33333333-3333-4333-8333-333333333333',
    '44444444-4444-4444-8444-444444444444'
  )
)
or transaction_id in (
  select id from transactions
  where user_id in (
    '99999999-9999-4999-8999-999999999999',
    '11111111-1111-4111-8111-111111111111',
    '33333333-3333-4333-8333-333333333333',
    '44444444-4444-4444-8444-444444444444'
  )
);

delete from mined_blocks
where miner_user_id in (
  '99999999-9999-4999-8999-999999999999',
  '11111111-1111-4111-8111-111111111111',
  '33333333-3333-4333-8333-333333333333',
  '44444444-4444-4444-8444-444444444444'
);

delete from mempool_transactions
where user_id in (
  '99999999-9999-4999-8999-999999999999',
  '11111111-1111-4111-8111-111111111111',
  '33333333-3333-4333-8333-333333333333',
  '44444444-4444-4444-8444-444444444444'
)
or transaction_id in (
  select id from transactions
  where user_id in (
    '99999999-9999-4999-8999-999999999999',
    '11111111-1111-4111-8111-111111111111',
    '33333333-3333-4333-8333-333333333333',
    '44444444-4444-4444-8444-444444444444'
  )
);

delete from notifications where user_id in (
  '99999999-9999-4999-8999-999999999999',
  '11111111-1111-4111-8111-111111111111',
  '33333333-3333-4333-8333-333333333333',
  '44444444-4444-4444-8444-444444444444'
);

delete from transaction_verifications where user_id in (
  '99999999-9999-4999-8999-999999999999',
  '11111111-1111-4111-8111-111111111111',
  '33333333-3333-4333-8333-333333333333',
  '44444444-4444-4444-8444-444444444444'
);

delete from transactions where user_id in (
  '99999999-9999-4999-8999-999999999999',
  '11111111-1111-4111-8111-111111111111',
  '33333333-3333-4333-8333-333333333333',
  '44444444-4444-4444-8444-444444444444'
);

delete from users
where email in (
  'admin@cryptowallet.com',
  'tabassum@cryptowallet.com',
  'nadia@cryptowallet.com',
  'arman@cryptowallet.com'
);

insert into users (id, name, email, role, password_hash, profile_image)
values
  (
    '99999999-9999-4999-8999-999999999999',
    'CryptoWallet Admin',
    'admin@cryptowallet.com',
    'admin',
    '$2a$12$o8TAhSQWJMXZoWLSfn5TVOnoM5BrMKO18kjQXrnrwqkiCt9JRr3ES',
    null
  ),
  (
    '11111111-1111-4111-8111-111111111111',
    'Jarin Tabassum Anisa',
    'tabassum@cryptowallet.com',
    'user',
    '$2a$12$vA0WPGqrCeBkWy6IlMFcoeqNBNaEMLTANg2cje7bGmQmY7a7qr8G2',
    null
  ),
  (
    '33333333-3333-4333-8333-333333333333',
    'Nadia Rahman',
    'nadia@cryptowallet.com',
    'user',
    '$2a$12$Imu5Yvut8zcQu.PtUrdrYuGaqxdfRECXT402F.nPGIo7L1NgPEaqO',
    null
  ),
  (
    '44444444-4444-4444-8444-444444444444',
    'Arman Hossain',
    'arman@cryptowallet.com',
    'user',
    '$2a$12$2DUX7aiRNI4sa21lEUEa6.0825u7n0I.02.qiK4Dy/nj4ZnvEwkAC',
    null
  );

insert into wallets (id, user_id, address, network, encrypted_private_key)
values
  (
    '99999999-9999-4999-8999-000000000001',
    '99999999-9999-4999-8999-999999999999',
    '0xA9D12A6b0E35F22AA09B55c0E73A9351E818A111',
    'sepolia',
    null
  ),
  (
    '22222222-2222-4222-8222-222222222222',
    '11111111-1111-4111-8111-111111111111',
    '0x8A1f3C6D9E2b4F70aC913F5D2B64e8C0A7d9B31F',
    'sepolia',
    null
  ),
  (
    '66666666-6666-4666-8666-666666666666',
    '33333333-3333-4333-8333-333333333333',
    '0x5D3aB31c90999888A3376Ff2f0C44B02f34f41D1',
    'sepolia',
    null
  ),
  (
    '77777777-7777-4777-8777-777777777777',
    '44444444-4444-4444-8444-444444444444',
    '0x97f32B4B9aF31E7d4F438D6B1f26ad7aB8912d40',
    'sepolia',
    null
  );

insert into wallet_balances (wallet_id, asset_id, balance, locked_balance)
select wallet_id::uuid, a.id, balance::numeric, 0
from coin_assets a
join (
  values
    ('99999999-9999-4999-8999-000000000001', 'ETH', 12.5),
    ('22222222-2222-4222-8222-222222222222', 'ETH', 18.245),
    ('22222222-2222-4222-8222-222222222222', 'BTC', 0.8432),
    ('22222222-2222-4222-8222-222222222222', 'USDC', 14500),
    ('22222222-2222-4222-8222-222222222222', 'DAI', 7200),
    ('22222222-2222-4222-8222-222222222222', 'BNB', 12.8),
    ('22222222-2222-4222-8222-222222222222', 'MATIC', 42000),
    ('22222222-2222-4222-8222-222222222222', 'SOL', 116.4),
    ('66666666-6666-4666-8666-666666666666', 'ETH', 9.75),
    ('77777777-7777-4777-8777-777777777777', 'ETH', 6.3)
) as seed(wallet_id, symbol, balance) on seed.symbol = a.symbol
on conflict (wallet_id, asset_id) do update set
  balance = excluded.balance,
  locked_balance = excluded.locked_balance,
  updated_at = now();

insert into notifications (id, user_id, type, title, message, created_at)
values
  (
    gen_random_uuid(),
    '11111111-1111-4111-8111-111111111111',
    'login',
    'Demo Account Ready',
    'Your CryptoWallet demo account is ready on Railway PostgreSQL.',
    now()
  ),
  (
    gen_random_uuid(),
    '99999999-9999-4999-8999-999999999999',
    'login',
    'Admin Account Ready',
    'Your CryptoWallet admin demo account is ready on Railway PostgreSQL.',
    now()
  );

commit;
