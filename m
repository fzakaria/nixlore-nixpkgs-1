From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 14:20:23 +0000
Message-ID: <308718.rc1589278083@nixpkgs.nixlore.dev>
In-Reply-To: <308718.rc1588817316@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.rc1588817316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1589278083
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -32,18 +47,34 @@ rustPlatform.buildRustPackage rec {
> [...]
>    # requires unstable rust features
>    RUSTC_BOOTSTRAP = 1;
>  
>    meta = {
> -    description = "ElKowars wacky widgets";
> +    description = "A widget system made in Rust to create widgets for any WM";
> +    longDescription = ''
> +      Eww (ElKowar's Wacky Widgets) is a widget system made in Rust, which lets

I agree with both of w-lfchen's suggestions about the description.
