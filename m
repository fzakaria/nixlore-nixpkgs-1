From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: py-tree-sitter-languages
Date: Wed, 26 Jun 2024 21:22:35 +0000
Message-ID: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[py-tree-sitter-languages](https://github.com/grantjenks/py-tree-sitter-languages) provides binary Python wheels for all tree sitter languages. The binary wheels remove the need to download and compile support for individual languages.

**Metadata**

* homepage URL: https://github.com/grantjenks/py-tree-sitter-languages
* source URL: https://github.com/grantjenks/py-tree-sitter-languages
* license: asl2
* platforms: unix, linux, darwin, etc

nixpkgs has already packaged [tree-sitter](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/tools/parsing/tree-sitter/default.nix) and [py-tree-sitter](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/tree-sitter/default.nix), so this ought to be relatively straightforward. The only trickiness might be in the way that language parsers are fetched/built. Perhaps the already-packaged [tree-sitter-grammars](https://search.nixos.org/packages?channel=24.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22tree-sitter-grammars%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tree-sitter-grammars) could be helpful here?

cc @marsam @Profpatsch 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322746
