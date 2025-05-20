From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 09:58:59 +0000
Message-ID: <404891.rc2097549608@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2097549608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,206 @@
> [...]
> +      enable = lib.mkEnableOption "OpenCloud";
> +
> +      package = lib.mkPackageOption pkgs "opencloud" { };
> +      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
> +      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
> +
> +      configDir = lib.mkOption {
> +        type = types.nullOr types.path;

```suggestion
        type = types.path;
```
