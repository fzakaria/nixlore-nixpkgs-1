From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 20:18:11 +0000
Message-ID: <376792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last step before the big PR to remove all remaining `substituteAll` for #237216.

Deals with some of the more interesting / less mechanical cases of replacing `substituteAll` and fixes some bugs in `oh-my-fish` and `lua-5` / `luajit`.

Regarding the lua-5/luajit change, I had more (confusing) thoughts here:
https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1929565867

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376792
base-commit: 4010f08a6b4a2f9a41193779aaec324fbecb3143
