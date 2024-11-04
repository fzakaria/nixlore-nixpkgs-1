From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler 2.5.16 -> 2.5.22 breaks nixosTests.gitlab
Date: Mon, 04 Nov 2024 11:25:26 +0000
Message-ID: <353632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353632
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The recent `bundler` update (https://github.com/NixOS/nixpkgs/pull/342863) broke the GitLab NixOS test, resulting in a blocked nixos-unstable channel.
The channel had been unblocked by [reverting](https://github.com/NixOS/nixpkgs/pull/353045) that update again.

Now we should find out what changed in bundler that makes `nixosTests.gitlab` fail. 
### Steps To Reproduce
Steps to reproduce the behavior:
1. Apply https://github.com/NixOS/nixpkgs/commit/4dd40b15d8b5eac7870930f574669560b0630519
2. Build `nixosTests.gitlab`

### Expected behavior
* `nixosTests.gitlab` succeeds.

### Screenshots
* [Hydra build 276947171](https://hydra.nixos.org/build/276947171) ([raw log](https://hydra.nixos.org/build/276947171/nixlog/21/raw))

### Notify maintainers
@NixOS/gitlab 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353632
