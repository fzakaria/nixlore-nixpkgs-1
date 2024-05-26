From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb_toolkit: Bump dependency cargo-pgrx to 0.11.3 to fix aarch64-linux build failure.
Date: Sun, 26 May 2024 11:33:00 +0000
Message-ID: <314812.c2132186456@nixpkgs.nixlore.dev>
In-Reply-To: <314812@nixpkgs.nixlore.dev>
References: <314812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314812#issuecomment-2132186456
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314812` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- postgresql12JitPackages.timescaledb_toolkit
- postgresql13JitPackages.timescaledb_toolkit
- postgresql14JitPackages.timescaledb_toolkit
- postgresql15JitPackages.timescaledb_toolkit
- postgresql16JitPackages.timescaledb_toolkit

  5 packages built:

- postgresql12Packages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
- postgresql14Packages.timescaledb_toolkit
- postgresql15Packages.timescaledb_toolkit
- postgresql16Packages.timescaledb_toolkit
