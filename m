From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 07 May 2025 09:00:35 +0000
Message-ID: <350375.rc2077168767@nixpkgs.nixlore.dev>
In-Reply-To: <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2077168767
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  autoPatchelfHook,
> +  cups,
> +  lib,
> +  requireFile,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

Not a blocker, but you can use finalAttrs syntax instead of rec, see other uses in nixpkgs
