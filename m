From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sun, 07 Jan 2024 19:08:31 +0000
Message-ID: <278454.rc1444056789@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1444056789
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cfg = config.services.mealie;
> +  pkg = pkgs.mealie;
> +in
> +{
> +  options.services.mealie = {
> +    enable = lib.mkEnableOption "Mealie, a recipe manager and meal planner";
> +
> +    listen_address = lib.mkOption {

Usually, NixOS options are in camel case.

```suggestion
    listenAddress = lib.mkOption {
```
