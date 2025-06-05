From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwl: init module
Date: Thu, 05 Jun 2025 19:56:25 +0000
Message-ID: <403978.rc2130113099@nixpkgs.nixlore.dev>
In-Reply-To: <403978.rc2127326954@nixpkgs.nixlore.dev>
References: <403978@nixpkgs.nixlore.dev> <403978.rc2127326954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403978#discussion_r2130113099
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
> @@ -0,0 +1,102 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.dwl;
> +in
> +{

what do you mean?
