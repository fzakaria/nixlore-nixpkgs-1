From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: bugfix postInstall hook and options
Date: Sat, 07 Jun 2025 06:58:48 +0000
Message-ID: <414592.rc2133491252@nixpkgs.nixlore.dev>
In-Reply-To: <414592.patch.51e0229d2dda@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev> <414592.patch.51e0229d2dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592#discussion_r2133491252
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -50,7 +50,7 @@ let
>          runHook postInstall
>        '';
>  
> -      postInstallPhase = ''
> +      postInstall = ''

This issue should have been caught when running the tests, doesn't it ?
