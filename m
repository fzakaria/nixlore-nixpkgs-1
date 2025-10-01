From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tomlq:_0.1.6_=E2=86=92_0.2.2?=
Date: Wed, 01 Oct 2025 16:11:45 +0000
Message-ID: <390198.rc2395143683@nixpkgs.nixlore.dev>
In-Reply-To: <390198.patch.cecd3dbea257@nixpkgs.nixlore.dev>
References: <390198@nixpkgs.nixlore.dev> <390198.patch.cecd3dbea257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390198#discussion_r2395143683
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
> @@ -2,25 +2,34 @@
> [...]
> +    hash = "sha256-obOR9q+fE5BnqZIsoL4zauKB+djEn1epqGwSjrI7QqU=";
>    };
>  
> -  cargoHash = "sha256-/n1+8n0zGs9qS5QQcAfXJ1kmRkcfsCTxQonEaFsNdHo=";
> +  cargoHash = "sha256-RkzAYVMycQwcewuP8wDbL06YddapyFhm+57CGOICey0=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
```
This is now the default behavior.
