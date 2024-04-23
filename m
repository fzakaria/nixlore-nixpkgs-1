From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: appstream cross
Date: Tue, 23 Apr 2024 17:49:51 +0000
Message-ID: <306335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306335
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

from nixpkgs repo, on master branch: `nix build .#pkgsCross.aarch64-multiplatform.appstream`

### Build log

https://gist.github.com/danielbarter/8bc524d3154ff46a1f97584e7cb3eb6d

Relevant part is 

`Message: Native appstream required for cross-building`

### Additional context

This should be relatively easy to fix, but I am not sure how to refer to the native version in the context of the function, without creating infinite recursion

### Notify maintainers

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306335
