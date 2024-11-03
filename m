From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_adminer_4.8.1_=E2=86=92_4.11_(pematon_fork)?=
Date: Sun, 03 Nov 2024 18:18:15 +0000
Message-ID: <353454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353454
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: adminer
- Latest released version: 4.8.1
- Current version on the unstable channel: 4.8.1
- Current version on the stable/release channel: 4.8.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

It's been 3 years since the last activity in the [original repo](https://github.com/vrana/adminer/commits/master/).
It's safe to say that the project has been abandoned by the original maintainer, but few forks remain active.

One of them is [pematon@adminer](https://github.com/pematon/adminer), this particular fork is rapidly updating, bringing latest bug fixes to the package.
Another one is: https://github.com/adminerevo/adminerevo which is already packaged in nixpkgs (with plugin support)

Keeping a unmaintained package for long period of time may attract CVEs, although none has been assigned AFAIK.

Should we use this fork and update the `adminer` package?

**Notify maintainers**

@jtojnar @sstef - Adminer maintainer
@drupol - who approved the adminer evo
@Mic92 - adminer user

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353454
