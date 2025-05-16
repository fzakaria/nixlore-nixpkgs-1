From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 16 May 2025 13:35:18 +0000
Message-ID: <407590.c2886748456@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2886748456
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dathere/qsv/blob/master/docs/FEATURES.md#special-features-for-building-qsv-binary-variants:
> Note that Polars is a very powerful library, but it has a lot of dependencies that drastically increases both compile time and binary size.

It might make sense to gate this feature behind an override option / feature gate, in the form of:
https://github.com/NixOS/nixpkgs/blob/adaa24fbf46737f3f1b5497bf64bae750f82942e/pkgs/development/tools/parsing/tree-sitter/default.nix#L20
