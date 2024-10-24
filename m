From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arxiv-latex-cleaner: init at 1.0.5
Date: Thu, 24 Oct 2024 06:53:44 +0000
Message-ID: <301137.rc1814376041@nixpkgs.nixlore.dev>
In-Reply-To: <301137.patch.28a9476fbc2a@nixpkgs.nixlore.dev>
References: <301137@nixpkgs.nixlore.dev> <301137.patch.28a9476fbc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301137#discussion_r1814376041
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix b/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  pythonRelaxDeps = [ "absl_py" ];
> +
> +  pythonImportsCheck = [ "arxiv_latex_cleaner" ];
> +
> +  meta = {
> +    description = "This tool allows you to easily clean the LaTeX code of your paper to submit to arXiv.";

```suggestion
    description = "Tool to clean the LaTeX code of your paper to submit to arXiv";
```
