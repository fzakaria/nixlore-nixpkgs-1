From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Thu, 05 Sep 2024 14:49:04 +0000
Message-ID: <339787.rc1745693462@nixpkgs.nixlore.dev>
In-Reply-To: <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1745693462
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -10,10 +16,32 @@ in
> [...]
> +        Alternatively, visit `https://gitlab.com/postmarketOS/buffybox/-/blob/unl0kr-2.0.0/unl0kr.conf`
> +      '';
> +
> +      example = lib.literalExpression ''
> +        {
> +            general.animations = true;
> +            theme = {
> +            default = "adwaita-dark";

Nitpick, but the indentation seems to be off on this line.
