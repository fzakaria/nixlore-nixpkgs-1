From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 15:42:56 +0000
Message-ID: <354823.rc1845002876@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1845002876
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "arxiv" ];
> +
> +  meta = {
> +    description = "Python wrapper for the arXiv API";
> +    homepage = "https://github.com/lukasschwab/arxiv.py";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/lukasschwab/arxiv.py";
    changelog = "https://github.com/lukasschwab/arxiv.py/releases/tag/${version}";
    license = lib.licenses.mit;
```
