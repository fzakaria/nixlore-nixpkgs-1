From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libspelling-0.4.4
Date: Thu, 07 Nov 2024 16:22:32 +0000
Message-ID: <354260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354260
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build libspelling-0.4.4.drv

### Build log
```
error: builder for '/nix/store/qm0k33bdcx2645a20nvy5ag9x4m14qgs-libspelling-0.4.4.drv' failed with exit code 1;
       last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/dclg16g3xmwa4c3447w6kymbz5nacwvj-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/89j44jyqjbk5a4k6am7jrmqsxvzchn55-source/build-aux/flatpak/libspelling_text_commits.patch
       > patching file lib/spelling-text-buffer-adapter.c
       > Hunk #1 succeeded at 52 with fuzz 2 (offset -14 lines).
       > Hunk #2 FAILED at 452.
       > Hunk #3 FAILED at 661.
       > Hunk #4 succeeded at 775 with fuzz 2 (offset -7 lines).
       > Hunk #5 FAILED at 864.
       > Hunk #6 FAILED at 992.
       > 4 out of 6 hunks FAILED -- saving rejects to file lib/spelling-text-buffer-adapter.c.rej
       For full logs, run 'nix log /nix/store/qm0k33bdcx2645a20nvy5ag9x4m14qgs-libspelling-0.4.4.drv'.
```
### Additional context

Apostrophe is pulling libspelling as dependency in my config.

### Notify maintainers

@bobby285271
@chuangzhu

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354260
