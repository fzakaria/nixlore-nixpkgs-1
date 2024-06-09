From: "koalalorenzo" <koalalorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?(BROKEN_DOWNGRADE)_Update_request:_nomad_1.7.7_=E2=86=92_1.8_(w?= =?utf-8?q?as_1.8)?=
Date: Sun, 09 Jun 2024 06:22:53 +0000
Message-ID: <318450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318450
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: nomad`
- Latest released version:

- Current version on the unstable channel: 1.7.7 (was 1.8.0)
- Current version on the stable/release channel: 1.7.7

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@rushmorem  @pradeepchhetri  @techknowlogick  @Cottand

-----

Note for maintainers: Please tag this issue in your PR.

Hello!
I am reaching out because I just noticed, again, an annoying situation with nixpkgs unstable. `nomad` got "downgraded" from 1.8 to 1.7.7 and a new package spawn called `nomad_1_8`.

The only issue I have is the following: **the new version of nomad (1.8) CAN NOT be downgraded to 1.7.7 without deleting the data directory**. this caused a small outage, I could roll back easily, but I would prefer in the future to see `nomad` pkgs always have the latest, and if I wanted to stick to 1.7 I would use `nomad_1_7`.

I have to be honest: I appreciate your work a log! I am happy to use Nix and even contribute with a small monthly donation. Thank you for your help!

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318450
