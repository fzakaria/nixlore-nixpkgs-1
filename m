From: "jamesobutler" <jamesobutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Wed, 28 Jan 2026 13:41:35 +0000
Message-ID: <355116.rc2736697020@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc2361280251@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc2361280251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r2736697020
X-GitHub-Login: jamesobutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  nspr,
> +  hwloc,
> +  fetchurl,
> +}:
> +
> +let
> +  pname = "Slicer3D";
> +  version = "5.6.2";

and to follow up here:
3D Slicer's latest stable release is now `5.10.0` - https://discourse.slicer.org/t/slicer-5-10-summary-highlights-and-changelog/45224
