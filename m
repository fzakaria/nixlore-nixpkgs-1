From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torzu: init at unstable 12.15.24
Date: Tue, 31 Dec 2024 14:34:36 +0000
Message-ID: <368370.rc1900140981@nixpkgs.nixlore.dev>
In-Reply-To: <368370.patch.a476cb19a613@nixpkgs.nixlore.dev>
References: <368370@nixpkgs.nixlore.dev> <368370.patch.a476cb19a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368370#discussion_r1900140981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  yasm,
> +  simpleini,
> +  zlib,
> +  vulkan-memory-allocator,
> +  zstd,
> +}:

```suggestion
{
  lib,
  stdenv,
  SDL2,
  autoconf,
  boost,
  catch2_3,
  cmake,
  fetchFromGitHub,
  cpp-jwt,
  cubeb,
  discord-rpc,
  enet,
  fetchgit,
  fetchurl,
  ffmpeg-headless,
  fmt,
  glslang,
  libopus,
  libusb1,
  libva,
  lz4,
  python3,
  unzip,
  nix-update-script,
  nlohmann_json,
  nv-codec-headers-12,
  pkg-config,
  qt6,
  vulkan-headers,
  vulkan-loader,
  yasm,
  simpleini,
  zlib,
  vulkan-memory-allocator,
  zstd,
}:
```
