From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ociTools.buildContainer` ignores the `mount` attribute
Date: Fri, 23 Feb 2024 12:45:09 +0000
Message-ID: <290879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290879
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`ociTools.buildContainer` accepts a [`mount` attribute](https://github.com/NixOS/nixpkgs/blob/b13bb492c717df11eaf63ad4af9a6d143b2fb8fa/pkgs/build-support/oci-tools/default.nix#L6) which, according to the documentation, specifies additional mounts that should be added to the container config.

However, this attribute is completely ignored in the code of `buildContainer`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290879
