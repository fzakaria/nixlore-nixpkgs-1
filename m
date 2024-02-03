From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 03 Feb 2024 13:13:12 +0000
Message-ID: <282133.rc1477063638@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1477063638
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";
> +    hash = "sha256-fnmC6WNd7xk8fphxkMZUq2+Qz+2mWIP2lvBUBAmUvHI";
> +    stripRoot = false;
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulglobal-drop-conflicting-lib.patch
> +    ./patches/fastcap-mulsetup-add-forward-declarations.patch

```suggestion
    ./fastcap-mulglobal-drop-conflicting-lib.patch
    ./fastcap-mulsetup-add-forward-declarations.patch
```

_Only a few packages_ do this thing of dedicating a subdirectory for patches. An uniform layout is better achieved by keeping all files in a same directory.
