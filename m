From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging] CODEOWNERS: Fix auto-patchelf path
Date: Wed, 09 Oct 2024 02:31:50 +0000
Message-ID: <347389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347389
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/340162 and https://github.com/NixOS/nixpkgs/pull/336261 it [started failing](https://github.com/NixOS/nixpkgs/actions/runs/11246996195/job/31269748379):

```
[err] line 59: "/pkgs/build-support/setup-hooks/auto-patchelf.py" does not match any files in repository
```

This fixes that.

Ping @layus @philiptaron @Scrumplex 

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347389
base-commit: 96ea2a3c2f44fb3c33fe6030efb4b2245eb6a284
