From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hiddify-app: incorrect license
Date: Tue, 31 Dec 2024 17:19:28 +0000
Message-ID: <369727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369727
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Upstream has updated the license to GPLv3 in https://github.com/hiddify/hiddify-app/commit/0f6b15057f626016fcd7a0c075f1c8c2f606110a with additional restrictions. All versions in nixpkgs report the license as `cc-by-nc-sa-40`, which is not up-to-date.

Not really sure if additional restrictions apply to source builds: [LICENSE.md#additional-conditions-to-gpl-v3](https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3)

> 1. Source Code Availability: If you use any part of this code, you must publish your source code on GitHub as a fork of the Hiddify repository and keep it up-to-date with any published app releases. Your repository should be shown as a fork of https://github.com/hiddify/hiddify-app .
> 2. Automated Release: All releases must be made using GitHub Actions.

## Notify maintainers

@aucub

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369727
