From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb: 2.12.2 -> 2.13.0
Date: Wed, 29 Nov 2023 20:20:19 +0000
Message-ID: <270910.c1832642400@nixpkgs.nixlore.dev>
In-Reply-To: <270910@nixpkgs.nixlore.dev>
References: <270910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270910#issuecomment-1832642400
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270910` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- postgresql12JitPackages.timescaledb
- postgresql12JitPackages.timescaledb-apache
- postgresql12Packages.timescaledb
- postgresql12Packages.timescaledb-apache

  16 packages built:

- postgresql13JitPackages.timescaledb
- postgresql13JitPackages.timescaledb-apache
- postgresql13Packages.timescaledb
- postgresql13Packages.timescaledb-apache
- postgresql14JitPackages.timescaledb
- postgresql14JitPackages.timescaledb-apache
- postgresql14Packages.timescaledb
- postgresql14Packages.timescaledb-apache
- postgresqlJitPackages.timescaledb (postgresql15JitPackages.timescaledb)
- postgresqlJitPackages.timescaledb-apache (postgresql15JitPackages.timescaledb-apache)
- postgresqlPackages.timescaledb (postgresql15Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql15Packages.timescaledb-apache)
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache

postgresql 12 failures are expected as timescaledb doesnt support that version
