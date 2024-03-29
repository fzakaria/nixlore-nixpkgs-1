From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Fri, 29 Mar 2024 15:34:06 +0000
Message-ID: <295651.rc1544627817@nixpkgs.nixlore.dev>
In-Reply-To: <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev> <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#discussion_r1544627817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -30,6 +30,7 @@ let
>      poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
>      poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
>      poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
> +    poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };

```suggestion
    poeblix = callPackage ./plugins/poeblix.nix { };
```
and even before that it wasn't sorted alphabetically.
