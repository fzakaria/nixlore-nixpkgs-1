From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Mon, 28 Oct 2024 02:27:05 +0000
Message-ID: <351767.rc1818293844@nixpkgs.nixlore.dev>
In-Reply-To: <351767.patch.084da85068b5@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.patch.084da85068b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1818293844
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

Use `./pkgs/development/node-packages/remove-attr.py elm-review` to also remove it from `node-packages.nix`.
And you should add an entry to `pkgs/development/node-packages/aliases.nix`.
