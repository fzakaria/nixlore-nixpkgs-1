From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.holo-layer: init at 0-unstable-2025-06-13
Date: Thu, 10 Jul 2025 08:06:12 +0000
Message-ID: <423955.rc2196929857@nixpkgs.nixlore.dev>
In-Reply-To: <423955.r3004416218@nixpkgs.nixlore.dev>
References: <423955@nixpkgs.nixlore.dev> <423955.r3004416218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423955#discussion_r2196929857
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -17,6 +17,10 @@ lib.packagesFromDirectoryRecursive {
>  
>    elpaca = callPackage ./manual-packages/elpaca { inherit (pkgs) git; };
>  
> +  holo-layer = callPackage ./manual-packages/holo-layer {
> +    inherit (pkgs) python3;
> +  };
> +

```suggestion
```

Since there is no elisp package `python3`, there is no need for this.  Deleting this and renaming `holo-layer/default.nix` to `holo-layer/package.nix` should be enough.
