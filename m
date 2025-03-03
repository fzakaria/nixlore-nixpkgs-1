From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 03 Mar 2025 11:21:16 +0000
Message-ID: <375328.rc1977338989@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975540121@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975540121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1977338989
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,63 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  makeWrapper,
> +  writeShellApplication,
> +  python3Packages,
> +  openssl,

I think certificate handling is better left to a proper module for the service, which we can add after the package is in Nixpkgs.
