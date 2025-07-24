From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Thu, 24 Jul 2025 14:30:25 +0000
Message-ID: <423792.rc2228698950@nixpkgs.nixlore.dev>
In-Reply-To: <423792.patch.81edb3c9865b@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev> <423792.patch.81edb3c9865b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#discussion_r2228698950
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -436,6 +436,7 @@ in
>        ];
>      };
>      phpPackage = mkPackageOption pkgs "php" {
> +      default = [ "php83" ];
>        example = "php82";
>      };

Wow, this `mkPackageOption`-thing is such a nice abstraction :upside_down_face:
