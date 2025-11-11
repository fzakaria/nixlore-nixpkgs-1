From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Tue, 11 Nov 2025 20:42:37 +0000
Message-ID: <394136.rc2515731384@nixpkgs.nixlore.dev>
In-Reply-To: <394136.rc2513966235@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev> <394136.rc2513966235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#discussion_r2515731384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -383,6 +391,19 @@ in
>        '';
>        example = "/mnt/nextcloud-file";
>      };
> +    extraSecrets = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;

fwiw this diff is missing braces around `pathWith {}`, but other than that :+1: .
