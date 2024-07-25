From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-floax: init at unstable-2024-07-24
Date: Thu, 25 Jul 2024 04:41:44 +0000
Message-ID: <329683.rc1690793325@nixpkgs.nixlore.dev>
In-Reply-To: <329683.patch.7c57f195d451@nixpkgs.nixlore.dev>
References: <329683@nixpkgs.nixlore.dev> <329683.patch.7c57f195d451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329683#discussion_r1690793325
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -707,6 +707,26 @@ in rec {
>      };
>    };
>  
> +  tmux-floax = mkTmuxPlugin {
> +    pluginName = "tmux-floax";
> +    rtpFilePath = "floax.tmux";
> +    version = "unstable-2024-07-24";

```suggestion
    version = "0-unstable-2024-07-24";
```
