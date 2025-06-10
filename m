From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l2tpns: init at 2.4.1
Date: Tue, 10 Jun 2025 18:10:01 +0000
Message-ID: <413644.rc2138508150@nixpkgs.nixlore.dev>
In-Reply-To: <413644.rc2138047954@nixpkgs.nixlore.dev>
References: <413644@nixpkgs.nixlore.dev> <413644.rc2138047954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413644#discussion_r2138508150
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/l2/l2tpns/package.nix b/pkgs/by-name/l2/l2tpns/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchgit,
> +  libcli,
> +}:
> +
> +stdenv.mkDerivation rec {

Fixed.
