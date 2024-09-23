From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:09:06 +0000
Message-ID: <336849.rc1771209944@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1770720248@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1770720248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771209944
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,163 @@
> [...]
> +}:
> +let
> +  cfg = config.services.pid-fan-controller;
> +  heatSource = {
> +    options = {
> +      name = lib.mkOption {
> +        type = lib.types.uniq lib.types.nonEmptyStr;
> +        description = "name of heat source";

I am not sure if i caught all grammar mistakes, but at least `languagetool` doesn't find any mistakes after my rewording. Are descriptions supposed to end with a period even if they are not proper English sentences (i.e. don't contain a verb)?
