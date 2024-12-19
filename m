From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:34:07 +0000
Message-ID: <354137.rc1891440981@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1832040553@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1832040553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891440981
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/headers.nix b/pkgs/os-specific/windows/cygwin/headers.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ln -s ${mingw_w64_headers}/include/w32api $out/include/
> +    cp -r newlib/libc/include/* $out/include/
> +    cp -r winsup/cygwin/include/* $out/include/
> +  '';
> +
> +  meta = {
> +    platforms = lib.platforms.windows;
> +  };

This had been marked as resolved but doesn't seem to have actually been?
