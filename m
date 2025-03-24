From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debos: init at 1.1.5
Date: Mon, 24 Mar 2025 17:14:13 +0000
Message-ID: <376345.rc2010613149@nixpkgs.nixlore.dev>
In-Reply-To: <376345.patch.c80bf390bf7b@nixpkgs.nixlore.dev>
References: <376345@nixpkgs.nixlore.dev> <376345.patch.c80bf390bf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376345#discussion_r2010613149
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debos/package.nix b/pkgs/by-name/de/debos/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  doCheck = false;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +

```suggestion
```
No version flag.
