From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.pkgs.context: broken in various ways, includes non-free material
Date: Sat, 23 Mar 2024 13:08:22 +0000
Message-ID: <298355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298355
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ConTeXt is broken in the following ways:
- running through the new LMTX doesn't work (format generation crashes due to `\Uchar` being undefined); people have to run `context --luatex` for now
- `tests.texlive.context` does not detect errors: the current run actually fails, but context returns exit code 0, so the build succeeds
- I understand from Debian that ConTeXt includes non-free fonts and ICC profiles and this does not come up in the license – this needs investigating

I suspect most of the issues are due to TL 2023 distributing incompatible versions of LMTX and ConTeXt.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298355
