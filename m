From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fslpy: init at 3.21.0
Date: Sat, 27 Jul 2024 01:52:15 +0000
Message-ID: <329952.rc1693723776@nixpkgs.nixlore.dev>
In-Reply-To: <329952.patch.75c3ed6d05d1@nixpkgs.nixlore.dev>
References: <329952@nixpkgs.nixlore.dev> <329952.patch.75c3ed6d05d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329952#discussion_r1693723776
X-GitHub-Login: natsukium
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

```suggestion
```
