From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yeahconsole: fix platforms, modernize
Date: Wed, 07 May 2025 20:34:45 +0000
Message-ID: <404539.rc2078452012@nixpkgs.nixlore.dev>
In-Reply-To: <404539.rc2078450396@nixpkgs.nixlore.dev>
References: <404539@nixpkgs.nixlore.dev> <404539.rc2078450396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404539#discussion_r2078452012
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yeahconsole/package.nix b/pkgs/by-name/ye/yeahconsole/package.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/jceb/yeahconsole";
>      license = lib.licenses.gpl2Only;
>      maintainers = with lib.maintainers; [ jceb ];
> -    platforms = lib.platforms.all;
> +    platforms = lib.platforms.linux;

I'm not sure. I don't have a BSD system to test.
