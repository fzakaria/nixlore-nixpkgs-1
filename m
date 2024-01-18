From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide a consistent base interface between `dockerTools.buildImage` and `dockerTools.buildLayeredImage`/`streamLayeredImage`
Date: Thu, 18 Jan 2024 02:53:43 +0000
Message-ID: <281672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281672
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildImage` and `buildLayeredImage`/`streamLayeredImage` are arguably the focus of the `dockerTools` utilities, but their interfaces are different enough that it's confusing to switch between them. Ideally, for simple images, it should be possible to switch between a single-layer and multi-layer image by only changing `buildImage`->`buildLayeredImage`.

Perhaps it would be useful to provide a base unified interface for those functions. It doesn't have to be another abstraction level, but just keep attribute names and behaviour consistent between both functions.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281672
