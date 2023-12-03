From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Sun, 03 Dec 2023 20:55:27 +0000
Message-ID: <270909.c1837597511@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#issuecomment-1837597511
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- postgresql14JitPackages.timescaledb_toolkit
- postgresqlJitPackages.timescaledb_toolkit (postgresql15JitPackages.timescaledb_toolkit)
- postgresql16JitPackages.timescaledb_toolkit

  7 packages built:

- postgresql12JitPackages.timescaledb_toolkit
- postgresql12Packages.timescaledb_toolkit
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14Packages.timescaledb_toolkit
- postgresqlPackages.timescaledb_toolkit (postgresql15Packages.timescaledb_toolkit)
- postgresql16Packages.timescaledb_toolkit
