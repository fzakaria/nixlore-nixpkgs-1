From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_nut_2.8.0_=E2=86=92_2.8.2?=
Date: Sat, 11 May 2024 15:00:30 +0000
Message-ID: <310868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310868
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: nixpkgs.nut
- Latest released version: 2.8.2

- Current version on the unstable channel: 2.8.0
- Current version on the stable/release channel: 2.8.0

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@nbp

NUT version 2.8.0 contains a critical bug: If the UPS autonomously switches to calibration mode, then NUT never updates its state once calibration is done. This means it will never take any action on loss of power, i.e. the UPS will run out its battery, likely damaging the hardware.

This was reported as https://github.com/networkupstools/nut/issues/2168, and is fixed in 2.8.2.

I believe this should be backported to stable.

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310868
