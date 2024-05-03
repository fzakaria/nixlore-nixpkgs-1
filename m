From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 07:07:27 +0000
Message-ID: <308718.rc1588817316@nixpkgs.nixlore.dev>
In-Reply-To: <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588817316
X-GitHub-Login: w-lfchen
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

This comma in front of the "which" feels wrong to me but I am no English native speaker so I could be mistaken
