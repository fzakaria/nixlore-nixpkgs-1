From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Thu, 22 Feb 2024 23:40:49 +0000
Message-ID: <289701.rc1500071542@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1499872993@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1499872993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1500071542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logiops/package.nix b/pkgs/by-name/lo/logiops/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "logiops";
> +    rev = "v${oldAttrs.version}";
> +    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
> +    # In v0.3.0, the `ipcgull` submodule was added as a dependency
> +    # https://github.com/PixlOne/logiops/releases/tag/v0.3.0
> +    fetchSubmodules = true;
> +  };
> +

nixpkgs-fmt shouldn't have any opinion to this in my experiences but that wasn't the point of my comment. patches is usually ordered right after src in the order it is used, not alphabetical.
