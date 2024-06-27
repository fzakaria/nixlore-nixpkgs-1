From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py-tree-sitter-languages
Date: Thu, 27 Jun 2024 00:58:27 +0000
Message-ID: <322746.c2192863472@nixpkgs.nixlore.dev>
In-Reply-To: <322746@nixpkgs.nixlore.dev>
References: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746#issuecomment-2192863472
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto [py-tree-sitter-languages](https://github.com/grantjenks/py-tree-sitter-languages) simplifies the process of using grammars -- downloading, building, linking, and so forth. I would be keen to take a nix-first approach to this if possible, but I was not able to find such an example. Is there a convenient way to use [tree-sitter-grammars](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars) grammars with [py-tree-sitter](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/tree-sitter/default.nix) or the tree-sitter CLI?

There are also a handful of packages that rely on py-tree-sitter-languages as a dependency including https://aider.chat/, so this would open up the possibility of packaging those as well.
