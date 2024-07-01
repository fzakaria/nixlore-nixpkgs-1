From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 13:42:46 +0000
Message-ID: <320502.rc1661079989@nixpkgs.nixlore.dev>
In-Reply-To: <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661079989
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,40 +1,55 @@
> [...]
> +    zlib-ng
>    ];
>  
>    doCheck = true;
>  
>    meta = {
>      description = "St. Petersburg genome assembler, a toolkit for assembling and analyzing sequencing data";
> +    changelog = "https://github.com/ablab/spades/blob/next/changelog.md";

```suggestion
    changelog = "https://github.com/ablab/spades/blob/${finalAttrs.version}/changelog.md";
```
Sorry. Had to pin the version. You were too fast.
