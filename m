From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Fri, 26 Jul 2024 05:29:45 +0000
Message-ID: <330046.rc1692530539@nixpkgs.nixlore.dev>
In-Reply-To: <330046.patch.05113f61f031@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.patch.05113f61f031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1692530539
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,105 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

```suggestion
```

discouraged practice, use `lib.` where needed
