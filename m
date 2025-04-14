From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: add upstream patch looking up wallpaper in NixOS-specific path
Date: Mon, 14 Apr 2025 05:21:00 +0000
Message-ID: <398493.rc2041432457@nixpkgs.nixlore.dev>
In-Reply-To: <398493.patch.c9371e37715d@nixpkgs.nixlore.dev>
References: <398493@nixpkgs.nixlore.dev> <398493.patch.c9371e37715d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398493#discussion_r2041432457
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
> @@ -36,6 +37,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-UKg3TIpyaqtynk6wLFFPpv69F74hmqfMVPra2+iFbvE=";
>    };
>  
> +  patches = [
> +    # TOOD: This is merged and will be included in the 7th Alpha release, remove it then.

typo: "TOOD"
