From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Thu, 28 Dec 2023 16:33:19 +0000
Message-ID: <277326.rc1437769797@nixpkgs.nixlore.dev>
In-Reply-To: <277326.patch.910829801085@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.patch.910829801085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1437769797
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -11,9 +11,8 @@ mkDerivation {
>    version = "0.19.1";

We should note that we're using a newer commit than 0.19.1
