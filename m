From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Fri, 23 Feb 2024 07:08:49 +0000
Message-ID: <282377.rc1500273934@nixpkgs.nixlore.dev>
In-Reply-To: <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1500273934
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -23,51 +23,102 @@ in
> [...]
> +        default = [];
> +        example = lib.literalExpression "[ pkgs.lsp-plugins ]";
> +        description = lib.mdDoc ''
> +          List of packages that provide LV2 plugins in `lib/lv2` that should
> +          be made available to wireplumber for [filter chains][wiki-filter-chain].
>  
> -    environment.systemPackages = [ cfg.package ];
> +          Config packages have their required lv2 plugins added automatically,

Nit: LV2 (again capitalization)
