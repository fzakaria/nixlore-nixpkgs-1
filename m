From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 06:29:45 +0000
Message-ID: <308718.rc1588789674@nixpkgs.nixlore.dev>
In-Reply-To: <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588789674
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -32,18 +46,27 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoTestFlags = cargoBuildFlags;
>  
>    # requires unstable rust features
>    RUSTC_BOOTSTRAP = 1;
>  
>    meta = {
> -    description = "ElKowars wacky widgets";
> +    description = "Elkowars Wacky Widgets, a widget system made in Rust to allow you create widgets for any WM.";

This can go in longDescription but not description, this is a bit long and doesn't follow guidelines (shouldn't end in period). Alternatively you can rephrase this to be shorter
