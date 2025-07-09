From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 20:50:07 +0000
Message-ID: <423544.rc2195946668@nixpkgs.nixlore.dev>
In-Reply-To: <423544@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2195946668
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conda-build/package.nix b/pkgs/by-name/co/conda-build/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    requests
> +    tqdm
> +    conda-index
> +  ];
> +
> +  meta = {
> +    description = "Commands and tools for building conda packages";
> +    homepage = "https://docs.conda.io/projects/conda-build/";

Add changelog:
```suggestion
    homepage = "https://docs.conda.io/projects/conda-build/";
    changelog = "https://github.com/conda/conda-build/blob/${version}/CHANGELOG.md";
```
