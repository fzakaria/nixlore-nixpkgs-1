From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlenavmap: init 3.0.16
Date: Sun, 30 Mar 2025 05:19:10 +0000
Message-ID: <394303.rc2020067917@nixpkgs.nixlore.dev>
In-Reply-To: <394303.patch.c0d7db4865c4@nixpkgs.nixlore.dev>
References: <394303@nixpkgs.nixlore.dev> <394303.patch.c0d7db4865c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394303#discussion_r2020067917
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/atools.nix b/pkgs/by-name/li/littlenavmap/atools.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  libsForQt5,
> +}:
> +
> +stdenv.mkDerivation rec {

optional, but preferred
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
