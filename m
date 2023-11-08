From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tplay: init at 0.4.5
Date: Wed, 08 Nov 2023 18:00:58 +0000
Message-ID: <266300.rc1387012204@nixpkgs.nixlore.dev>
In-Reply-To: <266300.rc1386964900@nixpkgs.nixlore.dev>
References: <266300@nixpkgs.nixlore.dev> <266300.rc1386964900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266300#discussion_r1387012204
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  meta = {
> +    description = "Terminal Media Player";
> +    homepage = "https://github.com/maxcurzi/tplay";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ demine ];

The motivation is to be found here:
[https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md)

And was primarily minded on the licenses not written in the preferred way. Then while at it I suggested a general change so it was more similar to the documentation example and many other packages.
