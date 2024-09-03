From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Tue, 03 Sep 2024 20:59:28 +0000
Message-ID: <323231.rc1742686020@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1742686020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,504 @@
> [...]
> +      mutablePlugins = mkEnableOption "Whether plugins/themes can be installed, updated, uninstalled manually.";
> +      mutableScrapers = mkEnableOption "Whether scrapers can be installed, updated, uninstalled manually.";
> +      plugins = pluginType "plugins";
> +      scrapers = pluginType "scrapers";
> +
> +      settings = mkOption {
> +        type = settingsType;
> +        description = ''Stash configuration'';

```suggestion
        description = "Stash configuration";
```
