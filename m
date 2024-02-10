From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 10 Feb 2024 08:47:21 +0000
Message-ID: <282133.rc1485019076@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1478380324@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1478380324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1485019076
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fastcap";
> +  version = "2.0-18Sep92";
> +
> +  src = fetchzip {
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";

Agreed. I'll change that
