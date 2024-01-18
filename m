From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Thu, 18 Jan 2024 20:50:09 +0000
Message-ID: <277565.rc1457963768@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1455938692@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1455938692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1457963768
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -20,18 +20,17 @@
> [...]
> -, enableWayland ? true
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +llvmPackages_16.stdenv.mkDerivation (finalAttrs: {
>    pname = "duckstation";
> -  version = "unstable-2023-09-30";
> +  version = "unstable-2024-01-08";

> it would require to download the `.git` directory.

That was also a problem before.
https://github.com/NixOS/nixpkgs/blob/2adf53bea0788813ffe187d38fdd5544425427fb/pkgs/applications/emulators/duckstation/default.nix#L40-L46
