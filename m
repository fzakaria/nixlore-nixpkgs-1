From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Wed, 04 Sep 2024 14:33:01 +0000
Message-ID: <338058.rc1743919967@nixpkgs.nixlore.dev>
In-Reply-To: <338058.rc1743903120@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.rc1743903120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1743919967
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cmake,
> +  cgal,
> +  boost,
> +  mpfr,
> +  gmp,
> +}:
> +
> +stdenv.mkDerivation rec {

Thanks! And also, do I directly commit the suggestions you provided, or do I make the changes on my own into one commit, or do I also add you as co-author to the commit. I'm not sure what the best practices are, or the guidelines for this repo, so it would be great to know! Thanks again for your help with this PR.
