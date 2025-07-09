From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 20:51:07 +0000
Message-ID: <423544.rc2195947976@nixpkgs.nixlore.dev>
In-Reply-To: <423544.patch.c21c75c45415@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.patch.c21c75c45415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2195947976
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-index/default.nix b/pkgs/development/python-modules/conda-index/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    zstandard
> +    click
> +    msgpack
> +  ];
> +
> +  meta = {
> +    description = "Create channels from collections of packages";
> +    homepage = "https://conda.github.io/conda-index/";

Add changelog:
```suggestion
    homepage = "https://conda.github.io/conda-index/";
    changelog = "https://github.com/conda/conda-index/blob/${version}/CHANGELOG.md";
```
