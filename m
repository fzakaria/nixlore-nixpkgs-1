From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Mon, 02 Jun 2025 21:37:42 +0000
Message-ID: <413294.rc2122203274@nixpkgs.nixlore.dev>
In-Reply-To: <413294.rc2122201544@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev> <413294.rc2122201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#discussion_r2122203274
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
> @@ -65,5 +65,4 @@ stdenv.mkDerivation rec {
>      platforms = lib.intersectLists platforms.linux liburcu.meta.platforms;
>      maintainers = [ maintainers.bjornfor ];
>    };
> -

Can we *NOT* do whitespace nits??? Please?
