From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop roblox clients
Date: Fri, 23 Aug 2024 13:27:01 +0000
Message-ID: <336748.rc1728976704@nixpkgs.nixlore.dev>
In-Reply-To: <336748.patch.97464b21a242@nixpkgs.nixlore.dev>
References: <336748@nixpkgs.nixlore.dev> <336748.patch.97464b21a242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336748#discussion_r1728976704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1547,6 +1548,7 @@ mapAliases ({
>    vikunja-frontend = throw "'vikunja-frontend' has been replaced by 'vikunja'"; # Added 2024-02-19
>    vimHugeX = vim-full; # Added 2022-12-04
>    vim_configurable = vim-full; # Added 2022-12-04
> +  vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package ineffective"; # Added 2024-08-23

```suggestion
  vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
```
