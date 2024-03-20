From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver,chromium: 122.0.6261.128 -> 123.0.6312.58
Date: Wed, 20 Mar 2024 21:40:36 +0000
Message-ID: <297459.c2010688777@nixpkgs.nixlore.dev>
In-Reply-To: <297459@nixpkgs.nixlore.dev>
References: <297459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297459#issuecomment-2010688777
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297459` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- aws-azure-login
- chromedriver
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
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-48182-gfbef26df7dde4308991c196fd3914ee8e832a55b
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/qr4l2bgbfa0xslx8rj3a3gvhxpisgdp2-vm-test-run-chromium-stable
~~~
