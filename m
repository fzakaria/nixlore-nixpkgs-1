From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clac: 0.3.3-unstable-2021-09-06 -> 0.3.4
Date: Sat, 18 Jan 2025 14:24:22 +0000
Message-ID: <374581.rc1921077573@nixpkgs.nixlore.dev>
In-Reply-To: <374581.rc1921070999@nixpkgs.nixlore.dev>
References: <374581@nixpkgs.nixlore.dev> <374581.rc1921070999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374581#discussion_r1921077573
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clac/package.nix b/pkgs/by-name/cl/clac/package.nix
> @@ -2,32 +2,39 @@
> [...]
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
> -    mkdir -p "$out/share/doc/clac"
> -    cp README* LICENSE "$out/share/doc/clac"
> +    mkdir -p $out/share/doc/clac
> +    cp README* LICENSE $out/share/doc/clac

I didn't see quotes in other packages and we can be sure that it doesn't contain special characters which could mess things up, but I don't mind adding them back.
