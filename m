From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fslpy: init at 3.21.0
Date: Sat, 03 Aug 2024 16:03:00 +0000
Message-ID: <329952.rc1702812754@nixpkgs.nixlore.dev>
In-Reply-To: <329952.rc1693723776@nixpkgs.nixlore.dev>
References: <329952@nixpkgs.nixlore.dev> <329952.rc1693723776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329952#discussion_r1702812754
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fslpy/default.nix b/pkgs/development/python-modules/fslpy/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      rtree
> +      trimesh
> +      wxpython
> +    ];
> +  };
> +
> +  nativeCheckInputs = [
> +    coverage

Removed.
