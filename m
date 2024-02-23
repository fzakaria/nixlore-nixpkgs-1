From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Fri, 23 Feb 2024 11:22:08 +0000
Message-ID: <288829.rc1500529792@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1499389182@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1499389182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1500529792
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix

Ah this. You could just ask for `jax` from `callPackage`. This has obvious implications for overrides (they have to be done in overlays if you care about passthru consistency) but this is a crime we commit through nixpkgs as far as I know
