From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver,chromium: 125.0.6422.141 -> 126.0.6478.55, rebase patches, extend tarball exclude
Date: Wed, 12 Jun 2024 03:55:51 +0000
Message-ID: <319193.c2162055768@nixpkgs.nixlore.dev>
In-Reply-To: <319193@nixpkgs.nixlore.dev>
References: <319193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319193#issuecomment-2162055768
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319193` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  19 packages failed to build:

- aws-azure-login
- chromium
- chromium.sandbox
- fast-cli
- grafana-kiosk
- mermaid-cli
- mermaid-filter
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

  3 packages built:

- chromedriver
- selendroid
- selenium-server-standalone
