From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request (security): Exim 4.97.1
Date: Mon, 01 Jan 2024 21:05:23 +0000
Message-ID: <278138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278138
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exim 4.97.1 has been released to fix CVE-2023-51766.
https://www.openwall.com/lists/oss-security/2023/12/29/2
This will also need a backport to the stable channel.

- Package name: exim
- Latest released version: 4.97.1
- Current version on the unstable channel: 4.96.2 (vulnerable
- Current version on the stable/release channel: 4.96.2 (vulnerable)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
  - 4.96: https://github.com/NixOS/nixpkgs/pull/266312


**Notify maintainers**

@ajs124, @dasJ, @4z3


-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278138
