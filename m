From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 21 Sep 2024 12:27:22 +0000
Message-ID: <323617.rc1769548457@nixpkgs.nixlore.dev>
In-Reply-To: <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1769548457
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,79 @@
> [...]
> +    enable = mkEnableOption "the Siyuan service";
> +
> +    package = mkPackageOption pkgs "siyuan" { };
> +
> +    language = mkOption {
> +      type = types.enum [ "zh_CN" "zh_CHT" "en_US" "fr_FR" "es_ES" ];
> +      default = "en_US";
> +      description = "The language Siyan should use.";

Misspelled package name
