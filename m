From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py-tree-sitter-languages
Date: Thu, 27 Jun 2024 08:09:39 +0000
Message-ID: <322746.c2194062212@nixpkgs.nixlore.dev>
In-Reply-To: <322746@nixpkgs.nixlore.dev>
References: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746#issuecomment-2194062212
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a convenient way to use [tree-sitter-grammars](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars) grammars with [py-tree-sitter](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/tree-sitter/default.nix?rgh-link-date=2024-06-27T00%3A58%3A27Z) or the tree-sitter CLI?

What do you mean exactly by the tree-sitter CLI?

> There are also a handful of packages that rely on py-tree-sitter-languages as a dependency including [aider.chat](https://aider.chat/), so this would open up the possibility of packaging those as well.

Finally I hear a good reason to package this python package :) See effort to fix this issue at https://github.com/NixOS/nixpkgs/pull/320783 .
