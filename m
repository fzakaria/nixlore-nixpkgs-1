From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: john: Missing AVX2 support
Date: Thu, 18 Jul 2024 17:00:49 +0000
Message-ID: <328226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was [brought to my attention](https://github.com/openwall/john/issues/5513#issuecomment-2236594571) we do not compile `john` with AVX2 support, which might have significant negative performance effects.

### Additional context

Apparently, `john` uses auto-detection, which we [disabled](https://github.com/NixOS/nixpkgs/commit/73cf5d961bcd06d3aa73ab7066cd59049eff8e7f) for compatibility and reproducibility.

Arch builds the project multiple times with different levels of CPU features ~~so that user can choose between performance and compatibility~~: https://gitlab.archlinux.org/archlinux/packaging/packages/john/-/blob/66e5e2c28aaaed440029c73190802cd26e7440ad/PKGBUILD#L75-80

### Notify maintainers

cc @offlinehacker @matthewbauer @CherryKitten @CyberShadow 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328226
