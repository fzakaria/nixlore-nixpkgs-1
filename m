From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Tue, 29 Oct 2024 09:15:04 +0000
Message-ID: <351767.rc1820404549@nixpkgs.nixlore.dev>
In-Reply-To: <351767.rc1818293844@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.rc1818293844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1820404549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
> @@ -13,7 +13,6 @@
>    "create-elm-app",
>    "elm-optimize-level-2",
>    "elm-pages",
> -  "elm-review",

We want `nodePackages.elm-review` to remain an alias after we remove it.
