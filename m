From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.luarocks: 3.11.1-1 -> 3.12.0
Date: Sun, 08 Jun 2025 19:54:55 +0000
Message-ID: <414504.rc2134812587@nixpkgs.nixlore.dev>
In-Reply-To: <414504.patch.794890dd317e@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev> <414504.patch.794890dd317e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504#discussion_r2134812587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -577,10 +578,13 @@ in
>        installShellFiles
>        lua
>        unzip
> +      versionCheckHook
>      ];

```suggestion
    ];
    versionCheckProgramArg = "--version";
```
