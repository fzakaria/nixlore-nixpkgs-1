From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 31 Aug 2024 21:57:50 +0000
Message-ID: <328544.rc1739925208@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.caa7a66dda7a@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.caa7a66dda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1739925208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blade-formatter/package.nix b/pkgs/by-name/bl/blade-formatter/package.nix
> @@ -1,30 +1,40 @@
> [...]
> +    yarnConfigHook
> +    yarnBuildHook
> +    yarnInstallHook
> +    nodejs
> +  ];
>  
>    passthru = {
>      updateScript = ./update.sh;

BTW This file could be removed - it contains many details related to `package*.json` files.
