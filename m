From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py-tree-sitter-languages
Date: Fri, 28 Jun 2024 12:21:28 +0000
Message-ID: <322746.c2196788680@nixpkgs.nixlore.dev>
In-Reply-To: <322746@nixpkgs.nixlore.dev>
References: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746#issuecomment-2196788680
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tree-sitter package comes with a CLI binary:

Yes but since this one _is_ packaged in Nixpkgs, and `python3.pkgs.tree-sitter` is also packaged, what exactly do you want to do with the [`tree-sitter-grammars`](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars) which are also packaged in their own way? I mean, what benefit do you get with py-tree-sitter-languages that you can't get by [`tree-sitter-grammars`](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars)?
