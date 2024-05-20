From: "guhou" <guhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removal request: git-credential-1password
Date: Mon, 20 May 2024 02:06:31 +0000
Message-ID: <313034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313034
X-GitHub-Login: guhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, not sure which template is most appropriate for this, apologies if the format is incorrect.

It looks like this package no longer exists upstream--the repository owner seems to have deleted or renamed their account. I'm not aware of any maintained forks of this project, so I think this package is completely dead, and should be removed from `nixpkgs`.

Note: while searching for forks, I noted that 1Password appears to [ship this feature natively](https://developer.1password.com/docs/ssh/). Without access to the original package, I can't say for sure they are equivalent, but may be worth investigating for any affected users.

- Package name: `git-credential-1password`
- Latest released version: GONE

- Current version on the unstable channel: `1.2.1`
- Current version on the stable/release channel: `1.2.1`

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@ivankovnatsky

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313034
