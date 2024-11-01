From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_xcodes_1.5.0_=E2=86=92_1.6.0?=
Date: Fri, 01 Nov 2024 11:32:50 +0000
Message-ID: <352844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352844
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: xcodes
- Latest released version: 1.6.0

- Current version on the unstable channel: 1.5.0
- Current version on the stable/release channel: 1.4.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@emilytrau @0x120581f

-----

Note for maintainers:

Apple introduced Secure Remote Password as part of their auth flow, and a few tools relying on the old auth method are now failing to authenticate, including `xcodes`.

More info about the issue here: https://github.com/XcodesOrg/XcodesApp/issues/630

The new version of `xcodes` (1.6.0) implements SRP and works again as intended.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352844
