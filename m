From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Thu, 28 Dec 2023 17:46:52 +0000
Message-ID: <277326.rc1437806040@nixpkgs.nixlore.dev>
In-Reply-To: <277326.rc1437769797@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.rc1437769797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1437806040
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -11,9 +11,8 @@ mkDerivation {
>    version = "0.19.1";

> directly in the version or just in a comment in code?

imo, I'd appreciate doing both (having the version string clearly indicate that it's not the upstream 0.19.1 tag, and also have a comment in here noting the current situation)
