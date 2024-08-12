From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt6.qtdeclarative: slightly less bad hack to make it build on Darwin again
Date: Mon, 12 Aug 2024 19:23:19 +0000
Message-ID: <334087.rc1714266956@nixpkgs.nixlore.dev>
In-Reply-To: <334087.rc1714264846@nixpkgs.nixlore.dev>
References: <334087@nixpkgs.nixlore.dev> <334087.rc1714264846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334087#discussion_r1714266956
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -4,24 +4,27 @@
> [...]
> -, python3
>  , lib
>  , pkgsBuildBuild
>  }:
>  
>  qtModule {
>    pname = "qtdeclarative";
> -  strictDeps = !stdenv.isDarwin; # fails to detect python3 otherwise

No idea, someone with an actual Darwin machine may want to investigate.
