From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Sun, 21 Sep 2025 10:58:53 +0000
Message-ID: <409479.rc2366175904@nixpkgs.nixlore.dev>
In-Reply-To: <409479.patch.ba99d1400d8c@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.patch.ba99d1400d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2366175904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proxydetox.nix b/nixos/modules/services/networking/proxydetox.nix
> @@ -0,0 +1,223 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  inherit (lib)

I think using lib.xxx is more readable than inheriting
