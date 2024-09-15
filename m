From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-pfn-extras: 0.7.6 -> 0.7.7
Date: Sun, 15 Sep 2024 23:46:35 +0000
Message-ID: <342135.rc1760397464@nixpkgs.nixlore.dev>
In-Reply-To: <342135.patch.5aed162d67bc@nixpkgs.nixlore.dev>
References: <342135@nixpkgs.nixlore.dev> <342135.patch.5aed162d67bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342135#discussion_r1760397464
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -1,39 +1,47 @@
> [...]
> -  ];
> +  # patches = [
> +  #   (fetchpatch {
> +  #     name = "relax-setuptools.patch";
> +  #     url = "https://github.com/pfnet/pytorch-pfn-extras/commit/96abe38c4baa6a144d604bdd4744c55627e55440.patch";
> +  #     hash = "sha256-85UDGcgJyQS5gINbgpNM58b3XJGvf+ArtGhwJ5EXdhk=";
> +  #   })
> +  # ];

```suggestion
```
