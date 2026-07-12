From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Sun, 12 Jul 2026 06:55:51 +0000
Message-ID: <422093.rc3565832768@nixpkgs.nixlore.dev>
In-Reply-To: <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r3565832768
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
> @@ -0,0 +1,186 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.backrest;
> +in
> +{
> +  options.services.backrest = with lib; {

Please don't use `with lib;` like this.
