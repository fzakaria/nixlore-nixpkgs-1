From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 13:22:36 +0000
Message-ID: <296679.rc1528520743@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1528520743
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,123 @@
> [...]
> +  inherit (lib) types;
> +  cfg = config.services.ocis;
> +in
> +
> +{
> +  options = {
> +    services.ocis = {
> +      enable = lib.mkEnableOption "Enable ownCloud Infinite Scale Stack.";

"Whether to enable" is added automatically, so this should only contain the name.

```suggestion
      enable = lib.mkEnableOption "ownCloud Infinite Scale";
```
