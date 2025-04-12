From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Sat, 12 Apr 2025 21:07:04 +0000
Message-ID: <398002.rc2040740900@nixpkgs.nixlore.dev>
In-Reply-To: <398002.patch.e552172722e8@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.patch.e552172722e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2040740900
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atracdenc/package.nix b/pkgs/by-name/at/atracdenc/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  libsndfile,
> +  stdenv,
> +}:
> +stdenv.mkDerivation rec {

this rec is unnecessary
```suggestion
stdenv.mkDerivation {
```
