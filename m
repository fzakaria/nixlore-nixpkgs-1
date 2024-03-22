From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vscode-extensions.snakemake.snakemake-lang: init at 0.1.8
Date: Fri, 22 Mar 2024 14:01:31 +0000
Message-ID: <287384.rc1535635549@nixpkgs.nixlore.dev>
In-Reply-To: <287384.patch.286f8f239e50@nixpkgs.nixlore.dev>
References: <287384@nixpkgs.nixlore.dev> <287384.patch.286f8f239e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287384#discussion_r1535635549
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3368,6 +3368,22 @@ let
> [...]
> +        };
> +        meta =  {
> +          changelog = "https://github.com/snakemake/snakemake-lang-vscode-plugin/blob/master/CHANGELOG.md";
> +          description = "Language support and snippets for Snakemake workflows (Snakefile, *.smk).";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=snakemake.snakemake-lang";
> +          homepage = "https://github.com/snakemake/snakemake-lang-vscode-plugin";
> +          license = lib.licenses.mit;
> +        };

```suggestion
         maintainers = with lib.maintainers; [ ];
        };
```
Optional: Consider adding yourself as a package maintainer.

- The commit adding yourself as a maintainer needs to be discrete from the package. And to come first as in order.
  - List of maintainers: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
