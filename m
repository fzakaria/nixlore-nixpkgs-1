From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 124.0.6367.118 -> 124.0.6367.155, chromedriver: 124.0.6367.91 -> 124.0.6367.155
Date: Wed, 08 May 2024 15:03:05 +0000
Message-ID: <309991.c2100795756@nixpkgs.nixlore.dev>
In-Reply-To: <309991@nixpkgs.nixlore.dev>
References: <309991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309991#issuecomment-2100795756
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309991` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

---

Did some brief manual testing under wayland and the usual:

~~~bash
# git describe --abbrev=40
24.05-pre-71704-g65d153261e9f006909d755d4c8e90058f34080c2
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/51xcpvqyvjwzg4wjmm65w72h1b4inp32-vm-test-run-chromium-stable
~~~
