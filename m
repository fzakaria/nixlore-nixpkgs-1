From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 22:06:07 +0000
Message-ID: <270696.rc1408477223@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1408477223
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> +# Organizing packages with callPackage {#chap-organizing}
> +
> +You can use [`stdenv.mkDerivation`](#sec-using-stdenv) to build packages, but it quickly becomes cumbersome when managing more than a small handful of packages. Nixpkgs provides a number of tools to help build and manage large sets of packages which depend on each other or on the Nixpkgs package set.
> +
> +## callPackage {#sec-callpackage}
> +
> +`pkgs.callPackage` is a tool for filling function arguments with `pkgs` attributes. For instance, if you have a file `foo.nix`:

```suggestion
`callPackage` is a tool for automatically passing arguments to a function. For instance, if you have a file `foo.nix`:
```
