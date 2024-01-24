From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop LLVM11
Date: Wed, 24 Jan 2024 20:43:20 +0000
Message-ID: <283591.rc1465515270@nixpkgs.nixlore.dev>
In-Reply-To: <283591.patch.ca5e01c3f4a4@nixpkgs.nixlore.dev>
References: <283591@nixpkgs.nixlore.dev> <283591.patch.ca5e01c3f4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283591#discussion_r1465515270
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20173,8 +20158,6 @@ with pkgs;
>    swig = swig3;
>    swigWithJava = swig;
>  
> -  c2ffi = callPackage ../development/tools/misc/c2ffi { };

Gentoo has a version from 2023 — would it be easy enough to just update this rather than dropping it?
