From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.polars: 1.7.1 -> 1.12.0
Date: Sat, 09 Nov 2024 01:44:06 +0000
Message-ID: <354656.rc1835199454@nixpkgs.nixlore.dev>
In-Reply-To: <354656.patch.b01d3ee0239c@nixpkgs.nixlore.dev>
References: <354656@nixpkgs.nixlore.dev> <354656.patch.b01d3ee0239c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354656#discussion_r1835199454
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix

@happysalada I had started clean from a nix-init template thus the huge diff. Instead of cd-ing into the subdirectory I'm using `-m` in maturin flags. The jemalloc overrides... I guess I over-engineered it
