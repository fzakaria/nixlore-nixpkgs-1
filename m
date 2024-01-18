From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 120.0.6099.216 -> 120.0.6099.224
Date: Thu, 18 Jan 2024 01:09:17 +0000
Message-ID: <281613.r1828517123@nixpkgs.nixlore.dev>
In-Reply-To: <281613@nixpkgs.nixlore.dev>
References: <281613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281613#pullrequestreview-1828517123
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Initially wanted to wait and keep this together with `ungoogled-chromium`, which is why I didn't immediately create a PR (after the tarball was made available).

But this is fine.
Thanks for your contribution!

PS: Are you planning to do a few of the next (maybe not the upcoming major) bumps as well? Chromium needs more maintainers in nixpkgs :)

Result of `nixpkgs-review pr 281613` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  2 packages failed to build:

- sharedown
- sitespeed-io

  15 packages built:

- aws-azure-login
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-cli
- mermaid-filter
- netflix
- percollate
- playwright-test
- puppeteer-cli
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- vhs
- wayback

---
```bash
# git describe --abbrev=40
24.05-pre-21169-ga64d9bf4fd139ceda4b4ab2a2d01ee175a6946f1
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/hnjdb4vl1zcwm1dfp2rhlpxp7c592cby-vm-test-run-chromium-stable
```
I also did some very brief manual testing.

Just waiting for ofborg eval to succeed before merging.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
