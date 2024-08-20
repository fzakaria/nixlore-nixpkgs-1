From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.tmp.cleanOnBoot` is `false` by default, whereas user expectation is that NixOS cleans on boot (`true`).
Date: Tue, 20 Aug 2024 15:28:08 +0000
Message-ID: <336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336089
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
By default, `/tmp` is not cleaned on boot, which is not what users expect because now it is not temporary storage.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Reboot
2. `/tmp` is not cleared

### Expected behavior
`/tmp` should be cleaned on boot by setting `boot.tmp.cleanOnBoot` to `true` by default. For niche usecases, it can still be configured by users to be `false`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Virtually every other distro cleans /tmp/ on every boot. We should not do things that users do not expect. `/tmp` not being, well, temporary, is such an unexpected thing.

### Notify maintainers
@SuperSandro2000 @stuebinm

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336089
