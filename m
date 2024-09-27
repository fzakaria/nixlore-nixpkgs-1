From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Fri, 27 Sep 2024 12:36:32 +0000
Message-ID: <344866.c2379174425@nixpkgs.nixlore.dev>
In-Reply-To: <344866@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#issuecomment-2379174425
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE**: I'll try running it again! **EDIT:** Same result.

Result of `nixpkgs-review pr 344866` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- elmPackages.elm-pages
- elmPackages.elm-verify-examples

  12 packages built:

- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-coverage
- elmPackages.elm-doc-preview
- elmPackages.elm-git-install
- elmPackages.elm-graphql
- elmPackages.elm-land
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-review
- elmPackages.elm-spa
- elmPackages.elm-upgrade
