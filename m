From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Fri, 01 Dec 2023 20:11:48 +0000
Message-ID: <270909.c1836716444@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#issuecomment-1836716444
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- postgresql14JitPackages.timescaledb_toolkit
- postgresqlJitPackages.timescaledb_toolkit (postgresql15JitPackages.timescaledb_toolkit)
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.timescaledb_toolkit

  6 packages built:

- postgresql12JitPackages.timescaledb_toolkit
- postgresql12Packages.timescaledb_toolkit
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14Packages.timescaledb_toolkit
- postgresqlPackages.timescaledb_toolkit (postgresql15Packages.timescaledb_toolkit)
