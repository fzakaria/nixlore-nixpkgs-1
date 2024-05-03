From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 06:53:28 +0000
Message-ID: <308718.rc1588806913@nixpkgs.nixlore.dev>
In-Reply-To: <308718.rc1588789674@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.rc1588789674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588806913
X-GitHub-Login: JohnRTitor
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

Rephrased the description to be shorter
Moved the long stuff to longDescription, does this look fine now?
