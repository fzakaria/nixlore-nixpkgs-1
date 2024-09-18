From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Wed, 18 Sep 2024 18:38:30 +0000
Message-ID: <342521.rc1765535607@nixpkgs.nixlore.dev>
In-Reply-To: <342521.patch.55a45406a60c@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.patch.55a45406a60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1765535607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -861,8 +861,8 @@ in {
>                nextcloud defined in an overlay, please set `services.nextcloud.package` to
>                `pkgs.nextcloud`.
>              ''
> -          else if versionOlder stateVersion "24.05" then nextcloud27
> -          else nextcloud29
> +          else if versionOlder stateVersion "24.11" then nextcloud29
> +          else nextcloud30
>          );

Has 28 never been the default?
