From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 07:32:01 +0000
Message-ID: <308718.rc1588839180@nixpkgs.nixlore.dev>
In-Reply-To: <308718.rc1588817316@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.rc1588817316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588839180
X-GitHub-Login: JohnRTitor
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

Well, I've always used it that way :)
better to have another opinion
I don't think it matters that much to be honest.
