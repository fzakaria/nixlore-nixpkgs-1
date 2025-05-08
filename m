From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [24.11]: ci/eval/compare: support optional byName argument
Date: Thu, 08 May 2025 08:00:51 +0000
Message-ID: <405159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports parts of #394797 and #402991 - purely for the cause of "we want no diff in workflows/ and ci/ to make backporting *other* changes easier".

My understanding is that those changes won't do much on stable, because there are no script using the argument, but they should also not do harm. Agreed, @winterqt?

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405159
base-commit: 97f265593a4888d1f4df1d924cf82dceb9fe561a
