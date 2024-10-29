From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Tue, 29 Oct 2024 08:53:34 +0000
Message-ID: <351767.rc1820372256@nixpkgs.nixlore.dev>
In-Reply-To: <351767.rc1818293844@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.rc1818293844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1820372256
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
> @@ -13,7 +13,6 @@
>    "create-elm-app",
>    "elm-optimize-level-2",
>    "elm-pages",
> -  "elm-review",

I checked `pkgs/development/node-packages/aliases.nix` and I don't see other elm packages listed there (besides `elm-test`)? Why does `elm-review` need to be listed and others not? Should I add others as well?
