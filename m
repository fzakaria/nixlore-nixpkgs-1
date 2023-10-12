From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: 0.23.0 -> 0.24.0
Date: Thu, 12 Oct 2023 03:34:21 +0000
Message-ID: <260560.rc1356018759@nixpkgs.nixlore.dev>
In-Reply-To: <260560.patch.bbbf613ed244@nixpkgs.nixlore.dev>
References: <260560@nixpkgs.nixlore.dev> <260560.patch.bbbf613ed244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260560#discussion_r1356018759
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
> @@ -38,7 +38,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    "--skip=pager_basic"
> +    "--skip=pager_basic_arg"
> +    "--skip=pager_env_bat_pager_override_config"
> +    "--skip=pager_env_pager_nooverride_config"
> +    "--skip=pager_more"
> +    "--skip=pager_most"
> +    "--skip=pager_overwrite"
> +  ];

This is a lot of tests failing, perhaps that should be mentioned to upstream?
