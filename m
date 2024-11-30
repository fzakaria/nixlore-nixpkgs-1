From: "tie-ling" <tie-ling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: Zathura sandbox binary not exposed by wrapper
Date: Sat, 30 Nov 2024 10:58:26 +0000
Message-ID: <360374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360374
X-GitHub-Login: tie-ling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

- Package name: zathura

Sandbox functionality was split into a second binary since [version 0.5.7](https://pwmt.org/news/zathura-0-5-7/index.html), which is located at  at ${pkgs.zathura.zathura_core}/bin/zathura_sandbox.

However this binary is not exposed by the wrapper, therefore inaccessible to users.

## Checklist

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@smironov @globin @TethysSvensson @9ary @smancill

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360374
