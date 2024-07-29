From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Package description] add information about packages that download unpatched binaries and need steam-run to function
Date: Mon, 29 Jul 2024 17:15:43 +0000
Message-ID: <330903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330903
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

When installing packages from nixpkgs, the packaged software can sometimes download its unpatched binaries. When a person is new to the nixpkgs ecosystem, it can take quite a lot of time to figure out what needs to be done to use them.

I propose to add some boolean to the package definition like "usesUnpatchedBinaries" that could show some help in the nixpkgs search page [here](https://search.nixos.org/packages). It could be a simple link to documentation that will where it will be explained what unpatched binaries are and how to use tools like `steam-run` or `nix-ld`.

Original proposal can be found in issue about fnm [here](https://github.com/NixOS/nixpkgs/issues/202401#issuecomment-2254533705). Originally I thought the package is broken because it didn't work outside of the box. I only learned later I can use it with nix-ld.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330903
