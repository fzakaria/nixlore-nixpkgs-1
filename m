From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: patch time crate for Rust 1.80
Date: Sat, 10 Aug 2024 11:04:30 +0000
Message-ID: <333605.rc1712624690@nixpkgs.nixlore.dev>
In-Reply-To: <333605.patch.2d426e13972d@nixpkgs.nixlore.dev>
References: <333605@nixpkgs.nixlore.dev> <333605.patch.2d426e13972d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333605#discussion_r1712624690
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rsbkb/default.nix b/pkgs/tools/text/rsbkb/default.nix
> @@ -6,16 +6,19 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "rsbkb";
> -  version = "1.4";
> +  version = "1.4_823b35";

The Nixpkgs convention is `1.4-unstable-YYYY-MM-DD` with the commit date. (But if you move to `cargoPatches` that won’t be relevant.)
