From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] chromedriver: 125.0.6422.78 -> 125.0.6422.141, {ungoogled-,}chromium: 125.0.6422.112 -> 125.0.6422.141
Date: Sat, 01 Jun 2024 17:39:30 +0000
Message-ID: <316313.c2143526632@nixpkgs.nixlore.dev>
In-Reply-To: <316313@nixpkgs.nixlore.dev>
References: <316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316313#issuecomment-2143526632
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 316313` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

~~~shell
# git describe --abbrev=40
24.05-pre-79556-g3a4ed45b894d10a18b96f1e96767f4e5df4b50a5
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/lmwvij3i3s7viq3dbay15c183fbi68wm-vm-test-run-chromium-stable
/nix/store/4yb9za7kkfzmbprzclpc301lylfihc15-vm-test-run-chromium-ungoogled
~~~
