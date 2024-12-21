From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages: doc containers still not appearing in binary cache
Date: Sat, 21 Dec 2024 11:01:21 +0000
Message-ID: <367072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367072
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
The texdoc containers are not available in the binary cache, despite having created `texlivePackages` for that purpose.

## Steps To Reproduce

Build `texlivePackages.amsmath.texdoc`: it will be downloaded from Norbert Preining's personal server.

## Expected behavior

All packages in `texlivePackages` should be built and cached.

## Additional context

Is https://github.com/NixOS/nixpkgs/pull/351919 related to this?
https://github.com/NixOS/nixpkgs/blob/9f36206578abde5ab43e512916a2099b290df88a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix#L70-L73

## Notify maintainers

@veprbl, cc @emilazy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367072
