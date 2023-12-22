From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce `appimageTools.wrap` and deprecate `appimageTools.wrapType1` and `appimageTools.wrapType2`
Date: Fri, 22 Dec 2023 11:33:05 +0000
Message-ID: <276034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276034
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #276029 I documented that `wrapType1` and `wrapType2` are the same due to a PR merged in early 2020. Similarly, there used to be a `extractType1` and `extractType2` functions, but in another PR from early 2020 they were deprecated, and a `extract` function was created instead.

This never happened with `wrapType1` and `wrapType2`, so we're stuck using either for what is essentially just a `wrap`. We could introduce a `wrap` function to do the same here.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276034
