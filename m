From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromedriver: 125.0.6422.78 -> 125.0.6422.141, {ungoogled-,}chromium: 125.0.6422.112 -> 125.0.6422.141
Date: Sat, 01 Jun 2024 01:11:01 +0000
Message-ID: <316226.c2143191391@nixpkgs.nixlore.dev>
In-Reply-To: <316226@nixpkgs.nixlore.dev>
References: <316226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316226#issuecomment-2143191391
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 316226` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  22 packages built:

- aws-azure-login
- chromedriver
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
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- vhs
- wayback

~~~shell
# git describe --abbrev=40
24.05-pre-82080-gf4c6d452efd86a135afa3c913e947a964e927cb4
# nix-build -A stable nixos/tests/chromium.nix
/nix/store/yb7sln3qajc24sq2afyjqrw6zij7wb75-vm-test-run-chromium-stable
~~~

and tested some basic video playbook on wayland/sway.
