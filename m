From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 06:28:29 +0000
Message-ID: <301204.rc1550999845@nixpkgs.nixlore.dev>
In-Reply-To: <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1550999845
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
> @@ -0,0 +1,118 @@
> [...]
> +      rev = "v${version}";
> +      hash = "sha256-faeWr1bRhnKsycJY89WqnRv8qIowUmz3EQvDyjtl63w=";
> +    };
> +    meta.license = lib.licenses.bsd3;
> +  };
> +
> +  readability = buildStyle rec {
> +    name = "readability";

Result of `nixpkgs-review pr 301204` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- valeStyles.readability

  7 packages built:

- valeStyles.alex
- valeStyles.google
- valeStyles.joblint
- valeStyles.microsoft
- valeStyles.proselint
- valeStyles.redhat
- valeStyles.write-good
```suggestion
    name = "Readability";
```
