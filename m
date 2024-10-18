From: "lucianthorr" <lucianthorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_nnn_4.9_=E2=86=92_5.0_(update_dependency)?=
Date: Fri, 18 Oct 2024 13:42:17 +0000
Message-ID: <349539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349539
X-GitHub-Login: lucianthorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: nnn
- Latest released version: 5.0

- Current version on the unstable channel: 4.9
- Current version on the stable/release channel: 5.0

- [ x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

-----

Note for maintainers:

Please tag this issue in your PR.

This is less of an update request and more of an update-dependency request.  I'm currently using 5.0 from the unstable channel.
When installing `nnn` on Mac, it tries to use `gsed` which is not available.  Would it be possible to add `gsed` as an installed dependency for Mac?
For reference: https://github.com/jarun/nnn/issues/728

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349539
