From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_`lua`_5.2_=E2=86=92_5.4?=
Date: Thu, 27 Jun 2024 21:23:27 +0000
Message-ID: <323016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323016
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `lua`
- Latest released version: 5.4

- Current version on the unstable channel: 5.2
- Current version on the stable/release channel: 5.2

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@teto

-----

Note for maintainers: Please tag this issue in your PR.

---

I discovered the package was out of date when trying to run an mGBA script (mGBA has support for lua scripting since 0.10, we are now at 0.13), and it wouldn't work. After some investigation, I found out that the script was using bitwise operators which are only supported since lua 5.3 (released in 2015!), while the current nix-packaged version in 5.2, released in 2011

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323016
