From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpvScripts.evafast: Specify upstream branch in `updateScript`
Date: Mon, 06 May 2024 08:58:48 +0000
Message-ID: <309509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309509
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Specified `mpvScripts.evafast.updateScript`'s `branch` argument.

The upstream repo's `HEAD` points to branch `master`,
whereas the currently-packaged version comes from branch `rewrite`

@purrpurrn This will need updating once upstream merges `rewrite` into `master`.


## Things done

- [x] Ran `nix-shell maintainers/scripts/update.nix --argstr package mpvScripts.evafast`
  confirmed the `updateScript` now behaves as desired
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309509
base-commit: d134ec1ad324337bb1285ee862a9d536ad4db8ec
