From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ungoogled-,}chromium: 121.0.6167.160 -> 121.0.6167.184
Date: Wed, 14 Feb 2024 22:27:43 +0000
Message-ID: <288696.c1944830940@nixpkgs.nixlore.dev>
In-Reply-To: <288696@nixpkgs.nixlore.dev>
References: <288696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288696#issuecomment-1944830940
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288696` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

  2 packages failed to build:

- sharedown
- sitespeed-io

  17 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-32953-gfcd1520abbd63136584dd4aee968aabdd3d1e3a4
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/biyjyf6diqzd53i5yp9hg8p45n3wl8jz-vm-test-run-chromium-ungoogled
/nix/store/ywkfxdqq7m76p3a6qmmycdx28859l3zc-vm-test-run-chromium-stable
~~~
