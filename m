From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The default java version in nixpkgs is EOL and insecure.
Date: Sun, 14 Jan 2024 10:44:48 +0000
Message-ID: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The default version of jdk and jre [in nixpkgs](https://github.com/NixOS/nixpkgs/blob/46cf5e9bf1465b7c0b8bc63e0bc23aa8a47ecc7c/pkgs/top-level/all-packages.nix#L16455-L16458) is currently jdk19, but jdk19 is [EOL and deprecated](https://jdk.java.net/19/), the [github repository](https://github.com/openjdk/jdk19u) hasn't been updated in a year and is archived.
This also applies to jdk20, adoptopenjdk15, adoptopenjdk16, temurin-bin-16, temurin-bin-18, temurin-bin-19 and temurin-bin-20.

### Notify maintainers

 @edwtjo @taku0

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280901
