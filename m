From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 25 Oct 2024 08:58:21 +0000
Message-ID: <351056.rc1816295718@nixpkgs.nixlore.dev>
In-Reply-To: <351056.r2394605834@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.r2394605834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816295718
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/README.md b/pkgs/applications/editors/emacs/elisp-packages/README.md
> @@ -0,0 +1,116 @@
> [...]
> +
> +- It downloads and overwrites the files `elpa-generated.nix`,
> +  `elpa-devel-generated.nix`, `recipes-archive-melpa.json`,
> +  `nongnu-generated.nix` and `nongnu-devel-generated.nix`;
> +- Tests each package set;
> +- Commits the changes.
> +
> +### From local update scripts

It would be good to reduce duplication.  But I do not have ideas how to do that yet.
