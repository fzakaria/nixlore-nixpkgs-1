From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 13:10:32 +0000
Message-ID: <282133.rc1461841392@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460541573@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460541573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461841392
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fastcap";
> +  version = "2.0-18Sep92";
> +
> +  src = fetchzip {
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";
> +    hash = "sha256-fnmC6WNd7xk8fphxkMZUq2+Qz+2mWIP2lvBUBAmUvHI";
> +    stripRoot=false;

Done.
