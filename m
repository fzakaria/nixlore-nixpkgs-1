From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nomad: fix versioning for 1.8
Date: Fri, 31 May 2024 20:38:08 +0000
Message-ID: <316247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316247
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

It seems that https://github.com/NixOS/nixpkgs/pull/315808 mistakenly replaced `nomad_1_7` with Nomad 1.8.0, this PR corrects that.

## Things done

Built `nomad_1_7` and `nomad_1_8` locally and verified they report correct versions.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316247
base-commit: 2ee512f5625419eec806f29eceb36f4312be1f02
