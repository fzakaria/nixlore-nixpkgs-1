From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Wed, 03 Jul 2024 01:21:42 +0000
Message-ID: <321113.rc1663358499@nixpkgs.nixlore.dev>
In-Reply-To: <321113.rc1662735452@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.rc1662735452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1663358499
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "talecast";
> +  version = "0.1.39";

it seems 1.39 is used on [crates.io](https://crates.io/crates/talecast) as well, so yes i would use that as the tag instead in this case
