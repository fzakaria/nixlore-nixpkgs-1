From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: use warnIf instead of assert
Date: Mon, 02 Jun 2025 17:18:02 +0000
Message-ID: <413299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413299
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing some asserts on versions, I realized that asserts are not good, warnings are better (see commit message). I then proceeded to write a nice helper function for configuration-common.nix to make sure we always do the right thing.

Then.. I realized that a bunch of people had the same idea that I had and wrote similar functions with different names in various files in the past. So I re-invented the wheel, fine.

Thus, I now standardized on the latest one and used it everywhere.

## Things done

- [x] Let's see what eval says.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413299
base-commit: b79d0b5f455e040a84bfd16f3635276d976d9268
