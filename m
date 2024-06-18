From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Tue, 18 Jun 2024 09:15:06 +0000
Message-ID: <320502.rc1644125836@nixpkgs.nixlore.dev>
In-Reply-To: <320502.rc1643692860@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.rc1643692860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1644125836
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -2,33 +2,36 @@
> [...]
> +
> +  cmakeFlags = [ "-DZLIB_ENABLE_TESTS=OFF" ];
>  
>    nativeBuildInputs = [ cmake ];
>  
>    buildInputs = [
> -    zlib
> +    zlib-ng

Do you mean that we should order the list? Well, it's done. I also reformatted long lines.
