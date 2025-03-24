From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestar: 2.13.0 -> 2.15.1
Date: Mon, 24 Mar 2025 12:21:41 +0000
Message-ID: <389812.rc2010074268@nixpkgs.nixlore.dev>
In-Reply-To: <389812.rc2010070749@nixpkgs.nixlore.dev>
References: <389812@nixpkgs.nixlore.dev> <389812.rc2010070749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389812#discussion_r2010074268
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
> @@ -101,11 +105,15 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
>    meta = {
>      homepage = "https://litestar.dev/";
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ bot-wxt1221 ];
> -    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
> +    changelog = "https://github.com/litestar-org/litestar/releases/tag/${src.tag}";

I run nixpkgs-update-script then it do.
