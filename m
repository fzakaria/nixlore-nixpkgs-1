From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sun, 16 Mar 2025 07:34:28 +0000
Message-ID: <390070.rc1997510338@nixpkgs.nixlore.dev>
In-Reply-To: <390070.patch.0867bf32d0db@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev> <390070.patch.0867bf32d0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#discussion_r1997510338
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/wlock.nix b/nixos/modules/services/desktops/wlock.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.wlock;
> +in
> +{
> +  options = {

Please add services.wlock.package option. There are many existing examples in nixpkgs already.
