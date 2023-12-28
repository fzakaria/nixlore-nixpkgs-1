From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Thu, 28 Dec 2023 17:19:44 +0000
Message-ID: <277326.rc1437793990@nixpkgs.nixlore.dev>
In-Reply-To: <277326.rc1437769797@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.rc1437769797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1437793990
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -11,9 +11,8 @@ mkDerivation {
>    version = "0.19.1";

directly in the version or just in a comment in code?

My understanding is that the official npm package is now also installing binaries from this commit as a version 0.19.1-6 https://www.npmjs.com/package/elm?activeTab=versions. Probably even official binaries are now updated https://github.com/elm/compiler/tree/master/installers/npm/packages even though the git tag is still pointing to commit from 2019.
