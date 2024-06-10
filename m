From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 10:19:59 +0000
Message-ID: <318015.rc1633011006@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1633011006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -94,46 +93,32 @@ let
> [...]
>    ];
>  
>    RAILS_ENV = "production";
>  
> -  buildPhase = ''
> -    node_modules=${yarnEnv}/libexec/Zammad/node_modules
> -    ${yarn2nix-moretea.linkNodeModulesHook}
> +  postBuild = ''

```suggestion
```
