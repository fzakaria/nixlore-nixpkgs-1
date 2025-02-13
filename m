From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Thu, 13 Feb 2025 13:09:01 +0000
Message-ID: <380312.rc1954465879@nixpkgs.nixlore.dev>
In-Reply-To: <380312.patch.5f411a7f057e@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev> <380312.patch.5f411a7f057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1954465879
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  makeBinaryWrapper,
> +  makeSetupHook,
> +  pkg-config,
> +  stdenv,
> +  targetPackages,
> +  vulkan-loader,
> +  wayland,
> +  xorg,

```suggestion
  lib,
  stdenv,
  makeSetupHook,
  makeBinaryWrapper,
  pkg-config,
  targetPackages,
  libGL,
  libxkbcommon,
  xorg,
  vulkan-loader,
  wayland,

  includeSettings ? true,

```
