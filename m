From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 124.0.6367.91 -> 124.0.6367.118, lower version range of `--ozone-platform-hint` patch
Date: Thu, 02 May 2024 00:24:27 +0000
Message-ID: <308358.c2089331708@nixpkgs.nixlore.dev>
In-Reply-To: <308358@nixpkgs.nixlore.dev>
References: <308358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308358#issuecomment-2089331708
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308358` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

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
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

---

Did some manual testing under wayland and the usual:
```shell
# git describe --abbrev=40
24.05-pre-68219-ge32981ab32c921f0506a3a560512e3a34726eafe
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/4v39lx2gkvw7ffbp6k0zbbg6k5kfb12c-vm-test-run-chromium-stable
```
