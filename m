From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] deepin desktop environment: update
Date: Sun, 16 Jun 2024 17:37:33 +0000
Message-ID: <310778.rc1641928527@nixpkgs.nixlore.dev>
In-Reply-To: <310778.rc1641569500@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev> <310778.rc1641569500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778#discussion_r1641928527
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin-anything.nix b/nixos/modules/services/desktops/deepin/deepin-anything.nix
> @@ -0,0 +1,47 @@
> [...]
> +  options = {
> +
> +    services.deepin.deepin-anything = {
> +
> +      enable = lib.mkEnableOption ''
> +        anything is derived from everything under Windows, and it is
> +        committed to providing a lightning-fast filename search function
> +        for Linux users, and provides offline search functions.

Also remove trailing dot
