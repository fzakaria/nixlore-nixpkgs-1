From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_unifi_8.5.6_=E2=86=92_8.6.9?=
Date: Sun, 10 Nov 2024 18:00:12 +0000
Message-ID: <355028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355028
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: unifi
- Latest released version: 8.6.9
- Current version on the unstable channel: 8.5.6
- Current version on the stable/release channel: 7.5.187 (unifi) or 8.5.6 (unifi8)
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Note: trying to enable unifi on unstable (as of 24.11pre703931.4aa36568d413), the system tries to compile the required version of mongodb. Considering that Unifi Controller is generally deployed on always-on low-spec machines, this task takes many hours (still have to end mine, so I can't even tell you if it completes or fails). Would it be possible to put the required mongodb version on cache.nixos.org?

**Notify maintainers**

@qubitnano @bjornfor 

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355028
