From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] breakup lib/generators.nix
Date: Sat, 05 Apr 2025 17:32:22 +0000
Message-ID: <396392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lib/generators.nix` file is getting bloated, we can break it up into smaller files. This makes it slightly cheaper to evaluate NixOS and more acceptable to merge additional generators in the future.

I started by breaking out `toDhall` because it's not used anywhere within Nixpkgs or NixOS (I added `toDhall` in 1cd48efa96bc677bfbf7111bd116d092521c3914).

 I didn't manage to get the doc comment into the manual so I left it in the original generators file.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396392
base-commit: aa44c348cbcbdada46a649642eb622bf605de3cf
