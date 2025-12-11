From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Thu, 11 Dec 2025 10:20:58 +0000
Message-ID: <408414.rc2610018226@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2607414943@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2607414943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2610018226
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -0,0 +1,771 @@
> +{ lib }:
> +{

The current set of definitions are all quite vanilla. Declaring as nix rather than json allows [other sources](https://github.com/NixOS/nixpkgs/blob/eae9cfbad2793d00b2f0c6039734cbb455b64d91/pkgs/development/tools/parsing/tree-sitter/grammars/README.md#supported-sources) or [build behaviour](https://github.com/NixOS/nixpkgs/blob/eae9cfbad2793d00b2f0c6039734cbb455b64d91/pkgs/development/tools/parsing/tree-sitter/grammars/README.md#modifying-build-behaviour) to be declared when needed without fragmenting these definitions.
