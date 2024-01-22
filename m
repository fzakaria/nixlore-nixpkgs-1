From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 13:04:16 +0000
Message-ID: <282133.rc1461834652@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460543229@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460543229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461834652
X-GitHub-Login: fedeinthemix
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

OK, I'll do it.
