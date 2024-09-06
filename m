From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: post-stc-ng test fixes
Date: Fri, 06 Sep 2024 10:43:48 +0000
Message-ID: <340046.rc1746919233@nixpkgs.nixlore.dev>
In-Reply-To: <340046.patch.e4b8a0a243d9@nixpkgs.nixlore.dev>
References: <340046@nixpkgs.nixlore.dev> <340046.patch.e4b8a0a243d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340046#discussion_r1746919233
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
> @@ -10,17 +10,9 @@ rustPlatform.buildRustPackage {
> [...]
> -    fileset = lib.fileset.unions [
> -      ./Cargo.lock
> -      ./Cargo.toml
> -      ./build.rs
> -      ./src
> -    ];
> -  };
> +  src = ./src;

Non‐blocking nit: `./switch-to-configuration` would match the `cargo new` naming convention.
