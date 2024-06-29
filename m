From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py-tree-sitter-languages
Date: Sat, 29 Jun 2024 22:58:29 +0000
Message-ID: <322746.c2198367216@nixpkgs.nixlore.dev>
In-Reply-To: <322746@nixpkgs.nixlore.dev>
References: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746#issuecomment-2198367216
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what exactly do you want to do with the [tree-sitter-grammars](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars) which are also packaged in their own way? I mean, what benefit do you get with py-tree-sitter-languages that you can't get by [tree-sitter-grammars](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars)?

My personal reasons:
1. `py-tree-sitter-languages` is a dependency for other interesting packages like aider.
2. I have no idea how to use `tree-sitter-grammars` and I have not been able to find documentation explaining how to use them thus far.

A possible third reason that I had not previously considered is that `py-tree-sitter-languages` allows loading languages dynamically at runtime. `tree-sitter-grammars` requires specifying languages statically at build time.
