From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hardened-chromium: init at 130.0.6723.69
Date: Tue, 29 Oct 2024 21:53:44 +0000
Message-ID: <352208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352208
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #352131

Two patches fail to apply:
```
patch fedora_patches/chromium-115-initial_prefs-etc-path.patch
patching file chrome/browser/first_run/first_run_internal_linux.cc
Hunk #1 FAILED at 20.
1 out of 1 hunk FAILED -- saving rejects to file chrome/browser/first_run/first_run_internal_linux.cc.rej

patch fedora_patches/chromium-130-hardware_destructive_interference_size.patch
patching file components/media_router/common/providers/cast/channel/enum_table.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file components/media_router/common/providers/cast/channel/enum_table.h.rej
```
If we ignore the failures, it continues to build (I stopped it after some minutes).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352208
base-commit: a9d5059a815bb3900d503f6e87b6821e09284f59
