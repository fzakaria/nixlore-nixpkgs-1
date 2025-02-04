From: "asappia" <asappia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Tue, 04 Feb 2025 14:39:20 +0000
Message-ID: <375260.rc1941304434@nixpkgs.nixlore.dev>
In-Reply-To: <375260.rc1940835954@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.rc1940835954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1941304434
X-GitHub-Login: asappia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  libnl,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation rec {

is it ok now ?
