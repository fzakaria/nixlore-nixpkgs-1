From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 16:49:19 +0000
Message-ID: <282133.rc1460543229@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460543229
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";
> +    hash = "sha256-fnmC6WNd7xk8fphxkMZUq2+Qz+2mWIP2lvBUBAmUvHI";
> +    stripRoot=false;
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulGlobal-drop_conflicting_lib.patch
> +    ./patches/fastcap-mulSetup-add_forward_declarations.patch

Files and dirs in general should be named lowercase with dashes: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation

```suggestion
    ./patches/fastcap-mulglobal-drop-conflicting-lib.patch
    ./patches/fastcap-mulsetup-add-forward-declarations.patch
```
