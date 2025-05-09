From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darling-dmg: fix compilation
Date: Fri, 09 May 2025 21:21:49 +0000
Message-ID: <405507.rc2082516295@nixpkgs.nixlore.dev>
In-Reply-To: <405507.rc2082459988@nixpkgs.nixlore.dev>
References: <405507@nixpkgs.nixlore.dev> <405507.rc2082459988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405507#discussion_r2082516295
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darling-dmg/package.nix b/pkgs/by-name/da/darling-dmg/package.nix
> @@ -25,6 +26,14 @@ stdenv.mkDerivation {
>      hash = "sha256-QM75GuFHl2gRlRw1BmTexUE1d9YNnhG0qmTqmE9kMX4=";
>    };
>  
> +  patches = [
> +    # Fix compilation
> +    (fetchpatch2 {
> +      url = "https://github.com/darlinghq/darling-dmg/pull/105/commits/b7c620f76a5f76748b3d14dd2a58e77f8b6ed0c0.patch";

Thanks!
