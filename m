From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: `bytedeco` JNI wrappers (various)
Date: Wed, 14 Feb 2024 17:51:21 +0000
Message-ID: <288834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288834
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`bytedeco` provides JNI wrappers for various C++ libraries, enabling their use in Java applications.

Packaging these for Nix can help Java application packagers to avoid native binary dependencies that would otherwise have to be pulled in by `gradle` and the likes. This removes the need for different deps hashes for different platforms in these packages, and improves the situation for setups where supply chain security is important.

**Metadata**

* homepage URL: http://bytedeco.org/
* source URL: https://github.com/bytedeco/javacpp-presets
* license: `asl20` or `gpl2Plus`
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288834
