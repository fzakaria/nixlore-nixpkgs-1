From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:33:42 +0000
Message-ID: <425040.c3196544568@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196544568
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could even add a bunch of links to documentations to guide new contributors on how to create and maintain a package, or even recommend that they create their own flake for maintaining it.

We have extensive documentation about how to contribute: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

The Quick Start to Adding a Package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

It also mentions alternatives, if your package is not fit for Nixpkgs:

> Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.

There is also a PR open to extend this part with a note about "flakes" as well: #418943.
