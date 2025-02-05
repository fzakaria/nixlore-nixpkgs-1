From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add an extraPackages option
Date: Wed, 05 Feb 2025 11:07:28 +0000
Message-ID: <371084.rc1942673351@nixpkgs.nixlore.dev>
In-Reply-To: <371084.patch.7cd6171d76ed@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev> <371084.patch.7cd6171d76ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084#discussion_r1942673351
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -323,6 +323,15 @@ in {
>        '';
>      };
>  
> +    extraPackages = mkOption {

For the sake of consistency, shouldn't these be added to nextcloud-cron & nextcloud-update-db?
Especially the former may also need things that one would add here.
