From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 25 Oct 2024 09:24:13 +0000
Message-ID: <351056.rc1816332787@nixpkgs.nixlore.dev>
In-Reply-To: <351056.r2394605834@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.r2394605834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816332787
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/README.md b/pkgs/applications/editors/emacs/elisp-packages/README.md
> @@ -0,0 +1,116 @@
> [...]
> +## Bulk Updating
> +
> +There are basically two methods for updating the Elisp package sets.
> +
> +### From `nix-community` Overlay
> +
> +The easiest one is to download and commit the package sets from [`nix-community`
> +Emacs Overlay](https://github.com/nix-community/emacs-overlay). The script

I recommend using [Semantic Line Breaks](https://sembr.org/) which is used at many places, such as Nix RFCs.
