From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Fri, 21 Feb 2025 08:37:16 +0000
Message-ID: <383768.rc1965076142@nixpkgs.nixlore.dev>
In-Reply-To: <383768.rc1964534908@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.rc1964534908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1965076142
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
> @@ -2,39 +2,48 @@
> [...]
> +  patches = [
> +    ./0001-CMake-Deploy-Fix.patch
> +    ./0002-Connect-Button-Fix.patch
>    ];
>  
>    meta = with lib; {
>      description = "Multi-purpose serial data visualization & processing program";
> -    mainProgram = "serial-studio";

Nothing wrong with that. I don't remember actively removing this and it must have slipped through the cracks when checking. Thanks for pointing it out. Fixed.
