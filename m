From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_hddtemp_0.3-beta15_=E2=86=92_0.31?=
Date: Mon, 30 Sep 2024 13:29:56 +0000
Message-ID: <345509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345509
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/slowpeek/hddtemp
- Package name: hddtemp
- Latest released version: 0.31

- Current version on the unstable channel: 0.3-beta15
- Current version on the stable/release channel: 0.3-beta15

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@peterhoeg

The currently nixos packaged version uses https://savannah.nongnu.org/projects/hddtemp/ as its source but this is no longer maintained. https://github.com/slowpeek/hddtemp is a recently updated fork. Note, to avoid name clashing in the event that the original project is resurrected, whilst the project is still called hddtpemp, the 'executable' has been named hddtemp-lt. Can you look to move to this fork as the source of the nixos packaged version? Alternatively, create a new nixos package for hddtemp-lt. If the alternative is chosen then its probably advisable to create a program.hddtemp.enable and a program.hddtemp.package option (in order to specify whether to use pkgs.hddtemp or pkgs.hddtemp-lt) ?

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345509
