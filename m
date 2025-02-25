From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.18.1 -> 2.18.2
Date: Tue, 25 Feb 2025 09:17:51 +0000
Message-ID: <384955.r2640234874@nixpkgs.nixlore.dev>
In-Reply-To: <384955@nixpkgs.nixlore.dev>
References: <384955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384955#pullrequestreview-2640234874
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-384955/nixpkgs]$ nix-build -A nixosTests.postgresql.timescaledb
/nix/store/cjp92fjvnfl9j1rz4cg5k88xdd7kcpi7-vm-test-run-timescaledb-postgresql-14.17
/nix/store/zldi49zahfndzh2jr53ws41f589lgj0j-vm-test-run-timescaledb-postgresql-jit-14.17
/nix/store/i34ajr254klqasc8qb4ddynvaw27yxca-vm-test-run-timescaledb-postgresql-15.12
/nix/store/6bw7rws6k086w096syp1x179bb8vc0nj-vm-test-run-timescaledb-postgresql-jit-15.12
/nix/store/xbwmwvi6rbvi5qrn6qidxhry73arnkv9-vm-test-run-timescaledb-postgresql-16.8
/nix/store/15lqxs5lzwiwn1kf3fikq50wy5slw32v-vm-test-run-timescaledb-postgresql-jit-16.8
/nix/store/1x230h4xjg1yg4jzrf0afwfm570iyl40-vm-test-run-timescaledb-postgresql-17.4
/nix/store/2rn8znwj1wblswmha91p7nla1q3ywlkm-vm-test-run-timescaledb-postgresql-jit-17.4
```

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
