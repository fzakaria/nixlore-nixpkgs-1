From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Tue, 18 Feb 2025 12:22:26 +0000
Message-ID: <367248.rc1959645513@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1958785734@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1958785734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1959645513
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  gtk2-x11,
> +  pkg-config,
> +  python3,
> +  gfortran,
> +  lesstif,

In fact, lesstif/motif is not even needed anymore. I've removed it from the dependency list with 98abd62.
