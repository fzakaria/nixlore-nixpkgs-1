From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tplay: init at 0.45
Date: Wed, 08 Nov 2023 06:11:17 +0000
Message-ID: <266041.rc1386041215@nixpkgs.nixlore.dev>
In-Reply-To: <266041.rc1385532867@nixpkgs.nixlore.dev>
References: <266041@nixpkgs.nixlore.dev> <266041.rc1385532867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266041#discussion_r1386041215
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  meta = {
> +    description = "Terminal Media Player";
> +    homepage = "https://github.com/maxcurzi/tplay";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [  ];

That's not true. That behaviour is deprecated. See the warning on line 149: [https://github.com/NixOS/nixpkgs/blob/master/lib/meta.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/meta.nix)
