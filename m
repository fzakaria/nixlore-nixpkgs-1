From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sat, 13 Dec 2025 04:56:18 +0000
Message-ID: <408414.c3648928691@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3648928691
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I understand, what do you mean by metadata, `grammar-sources.nix` ?

Each of the grammar repos have a `tree-sitter.json` with the grammar metadata. The build [checks that against the nix package version](https://github.com/NixOS/nixpkgs/blob/45bd6335a6194030601707ec1f9459d0519bee5c/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix#L42-L55) and logs an error when there's a mismatch.
