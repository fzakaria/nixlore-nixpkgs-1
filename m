From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l2tpns: init at 2.4.1
Date: Tue, 10 Jun 2025 14:24:10 +0000
Message-ID: <413644.rc2138047954@nixpkgs.nixlore.dev>
In-Reply-To: <413644.patch.326e8b9c8f23@nixpkgs.nixlore.dev>
References: <413644@nixpkgs.nixlore.dev> <413644.patch.326e8b9c8f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413644#discussion_r2138047954
X-GitHub-Login: ethancedwards8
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

consider using the finalAttrs pattern
