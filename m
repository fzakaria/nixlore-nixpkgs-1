From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 02:36:03 +0000
Message-ID: <336849.rc1770724066@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1770724066
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,163 @@
> [...]
> +  cfg = config.services.pid-fan-controller;
> +  heatSource = {
> +    options = {
> +      name = lib.mkOption {
> +        type = lib.types.uniq lib.types.nonEmptyStr;
> +        description = "name of heat source";
> +      };
> +      wildcard_path = lib.mkOption {

```suggestion
      wildcardPath = lib.mkOption {
```
camelCase everything, please.
