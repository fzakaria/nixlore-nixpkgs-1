From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 02:21:35 +0000
Message-ID: <351056.rc1978503089@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.c11ed93724c7@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.c11ed93724c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978503089
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json b/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json
> @@ -0,0 +1,32 @@
> +{
> +    "elpa": {
> +        "overlay_url": "https://raw.githubusercontent.com/nix-community/emacs-overlay/master/repos/elpa/elpa-generated.nix",
> +        "generated_file": "elpa-generated.nix",
> +        "nix_attribute": "emacsPackages.elpaPackages"

`emacsPackages` is a deprecated alias for `emacs.pkgs`.

```suggestion
        "nix_attribute": "emacs.pkgs.elpaPackages"
```
