From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 03:36:13 +0000
Message-ID: <362907.rc1875280331@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875280331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
> @@ -0,0 +1,86 @@
> [...]
> +    ;
> +in
> +{
> +  options.services.immich-public-proxy = {
> +    enable = mkEnableOption "Immich Public Proxy";
> +    package = lib.mkPackageOption pkgs "immich-public-proxy" { };
> +
> +    immich-url = mkOption {

```suggestion
    immichUrl = mkOption {
```
would be more typical I think
