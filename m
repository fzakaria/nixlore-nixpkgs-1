From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lite-xl: 2.1.7 -> 2.1.8
Date: Tue, 10 Jun 2025 03:05:09 +0000
Message-ID: <415395.rc2136826310@nixpkgs.nixlore.dev>
In-Reply-To: <415395.patch.dde0017c4d8d@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev> <415395.patch.dde0017c4d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395#discussion_r2136826310
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
> @@ -5,46 +5,55 @@
> [...]
> +    cmake
>    ];
>  
>    buildInputs = [
>      freetype
>      lua5_4
>      pcre2
>      SDL2

Do we still need SDL2? Looks like they dropped SDL2 in favour of SDL3.
