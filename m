From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii: 6.1.21 -> 6.1.24, firefly-iii-data-importer: 1.5.6 -> 1.5.7
Date: Fri, 15 Nov 2024 00:25:56 +0000
Message-ID: <355838.rc1843041837@nixpkgs.nixlore.dev>
In-Reply-To: <355838.patch.0c7f7224aa3e@nixpkgs.nixlore.dev>
References: <355838@nixpkgs.nixlore.dev> <355838.patch.0c7f7224aa3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355838#discussion_r1843041837
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -22,18 +22,16 @@ let
>    env-nonfile-values = filterAttrs (n: v: ! hasSuffix "_FILE" n) cfg.settings;
>  
>    fileenv-func = ''
> +  '';
> +

This isn't used anymore.
```suggestion
```
