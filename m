From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.11.2 -> 0.11.3
Date: Fri, 26 Jan 2024 17:51:51 +0000
Message-ID: <283988.c1912454118@nixpkgs.nixlore.dev>
In-Reply-To: <283988@nixpkgs.nixlore.dev>
References: <283988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283988#issuecomment-1912454118
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283988` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- postgresql12JitPackages.timescaledb_toolkit
- postgresql12Packages.timescaledb_toolkit
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14JitPackages.timescaledb_toolkit
- postgresql14Packages.timescaledb_toolkit
- postgresqlJitPackages.timescaledb_toolkit (postgresql15JitPackages.timescaledb_toolkit)
- postgresqlPackages.timescaledb_toolkit (postgresql15Packages.timescaledb_toolkit)
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.timescaledb_toolkit

  1 package built:

- cargo-pgrx
