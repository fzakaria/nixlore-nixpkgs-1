From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Wed, 13 Mar 2024 17:34:34 +0000
Message-ID: <295452.rc1523668511@nixpkgs.nixlore.dev>
In-Reply-To: <295452.rc1522300711@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.rc1522300711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1523668511
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -0,0 +1,36 @@
> [...]
> +let
> +  cfg = config.programs.appimage;
> +  package = pkgs.appimage-run.override {extraPkgs = pkgs: cfg.extraPackages;};
> +in
> +
> +{
> +  options = {
> +    programs.appimage = {

Added, but not sure how useful that really is in this case.
