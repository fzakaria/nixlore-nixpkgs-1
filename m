From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 06 Jun 2025 01:12:40 +0000
Message-ID: <408414.rc2131224333@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2130805645@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2130805645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2131224333
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix

Yes, I'm liking that approach more now too. It will make possible name conflict more evident and reduces the amount of implicit behaviour that's externally visible. The behaviour remains, but the `language` attr can be inferred from the containing name if unspecificied, rather than the inverse which happens now.
