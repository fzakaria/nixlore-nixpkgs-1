From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Mon, 19 May 2025 13:41:06 +0000
Message-ID: <408696.rc2095743525@nixpkgs.nixlore.dev>
In-Reply-To: <408696.rc2095619203@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.rc2095619203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r2095743525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
> @@ -0,0 +1,40 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

You have to add `lib.` to the values that are throwing errors, for example `mkIf` becomes `lib.mkIf`.
