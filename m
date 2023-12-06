From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Wed, 06 Dec 2023 00:16:27 +0000
Message-ID: <272183.rc1416459473@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1415688539@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1415688539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416459473
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
> @@ -6,11 +6,14 @@ The Nix Packages collection (Nixpkgs) is a set of thousands of packages for the
> [...]
>  
> -This manual primarily describes how to write packages for the Nix Packages collection
> -(Nixpkgs). Thus it’s mainly for packagers and developers who want to add packages to
> -Nixpkgs. If you like to learn more about the Nix package manager and the Nix
> -expression language, then you are kindly referred to the [Nix manual](https://nixos.org/nix/manual/).
> -The NixOS distribution is documented in the [NixOS manual](https://nixos.org/nixos/manual/).
> +This document is the user [_reference_](https://nix.dev/contributing/documentation/diataxis#reference) manual for Nixpkgs.
> +Its purpose is to contain consise and complete listings of all functions, arguments and attributes with examples and cross-links.

I like the suggestion, except "Nixpkgs machinery". Probably extra emphasis not needed:

```suggestion
It describes entire public interface of Nixpkgs in a concise and orderly manner, and all relevant behaviors, with examples and cross-references.
```
