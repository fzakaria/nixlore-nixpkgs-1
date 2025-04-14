From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Mon, 14 Apr 2025 14:07:05 +0000
Message-ID: <398002.rc2042219215@nixpkgs.nixlore.dev>
In-Reply-To: <398002.rc2040740900@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.rc2040740900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2042219215
X-GitHub-Login: ddelabru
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

Thank you, removed this `rec`
