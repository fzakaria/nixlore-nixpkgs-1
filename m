From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lite-xl: 2.1.7 -> 2.1.8
Date: Tue, 10 Jun 2025 16:10:15 +0000
Message-ID: <415395.rc2138299283@nixpkgs.nixlore.dev>
In-Reply-To: <415395.rc2136826310@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev> <415395.rc2136826310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395#discussion_r2138299283
X-GitHub-Login: luftmensch-luftmensch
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

Removed SDL2 as suggested
