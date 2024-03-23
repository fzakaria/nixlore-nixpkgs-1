From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-pgrx: refactor
Date: Sat, 23 Mar 2024 11:49:11 +0000
Message-ID: <296336.c2016466696@nixpkgs.nixlore.dev>
In-Reply-To: <296336@nixpkgs.nixlore.dev>
References: <296336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296336#issuecomment-2016466696
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296336` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- postgresql13JitPackages.timescaledb_toolkit
- postgresql14JitPackages.timescaledb_toolkit
- postgresqlJitPackages.timescaledb_toolkit (postgresql15JitPackages.timescaledb_toolkit)
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.timescaledb_toolkit

  8 packages built:

- cargo-pgrx_0_10_2
- cargo-pgrx_0_11_2
- cargo-pgrx_0_11_3
- postgresql12JitPackages.timescaledb_toolkit
- postgresql12Packages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14Packages.timescaledb_toolkit
- postgresqlPackages.timescaledb_toolkit (postgresql15Packages.timescaledb_toolkit)
