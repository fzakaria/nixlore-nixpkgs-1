From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Fri, 08 Dec 2023 00:26:12 +0000
Message-ID: <272183.rc1419794986@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416041620@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416041620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1419794986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
> @@ -6,11 +6,14 @@ The Nix Packages collection (Nixpkgs) is a set of thousands of packages for the
> [...]
> -Nixpkgs. If you like to learn more about the Nix package manager and the Nix
> -expression language, then you are kindly referred to the [Nix manual](https://nixos.org/nix/manual/).
> -The NixOS distribution is documented in the [NixOS manual](https://nixos.org/nixos/manual/).
> +This document is the user [_reference_](https://nix.dev/contributing/documentation/diataxis#reference) manual for Nixpkgs.
> +Its purpose is to contain consise and complete listings of all functions, arguments and attributes with examples and cross-links.
> +
> +To discover other kinds of documentation:
> +- [nix.dev](https://nix.dev/): Documentation entry-point including tutorials and guides for the Nix package manager and the Nix expression language

I don't think that makes sense, `nix.dev` is not just for Nix itself. Shouldn't be a concern anymore with the updated description of nix.dev from https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416460985
