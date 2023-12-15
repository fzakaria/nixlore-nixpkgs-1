From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium: 120.0.6099.71 -> 120.0.6099.109
Date: Fri, 15 Dec 2023 04:12:43 +0000
Message-ID: <274298.r1783094299@nixpkgs.nixlore.dev>
In-Reply-To: <274298@nixpkgs.nixlore.dev>
References: <274298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274298#pullrequestreview-1783094299
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 274298` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sharedown
- sitespeed-io

  18 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
$ git describe --abbrev=40
24.05-pre-8364-g66dfb4f60f77de162c6fa785e5b1a0ca658d6a9b
$ nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/3bj4hkvbhmsliidr5sfix2b5k3rx9x91-vm-test-run-chromium-ungoogled
/nix/store/vhlkgwxkcq5qsddrw2a9sz8cyzyhjyn1-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
