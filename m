From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium: 118.0.5993.70 -> 118.0.5993.88, fix update.py
Date: Fri, 20 Oct 2023 14:41:22 +0000
Message-ID: <262147.c1772869171@nixpkgs.nixlore.dev>
In-Reply-To: <262147@nixpkgs.nixlore.dev>
References: <262147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262147#issuecomment-1772869171
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262147` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  19 packages built:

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
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
nix-build -A stable -A ungoogled nixos/tests/chromium.nix 
/nix/store/f91zrk3gncni53p4w3x071c3fss17jzq-vm-test-run-chromium-stable
/nix/store/vq0ga778yc5kw3blx7r6vq1j4rgrnzb6-vm-test-run-chromium-ungoogled
```
