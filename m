From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Fri, 29 Nov 2024 05:19:37 +0000
Message-ID: <282798.rc1862961752@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1862961752
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -234,7 +238,7 @@ let
>  replace-with = "vendored-sources"
>  
>  [source.vendored-sources]
> -directory = "cargo-vendor-dir"
> +directory = "cargo-vendor-dir/registry"

The default packages for crate are installed here.
