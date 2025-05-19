From: "xan-verse" <xan-verse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Mon, 19 May 2025 14:02:51 +0000
Message-ID: <408696.rc2095789237@nixpkgs.nixlore.dev>
In-Reply-To: <408696.rc2095619203@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.rc2095619203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r2095789237
X-GitHub-Login: xan-verse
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

Oh yeah that's right.. Sorry that was pretty stupid of me. I've changed it now.

I looked a bit into it and the community overall does think `with lib` is a terrible practice for nixpkgs. I used it since I based myself on existing window managers in nixpkgs, should I rectify those uses of `with lib` as well or is it best to leave as is?
