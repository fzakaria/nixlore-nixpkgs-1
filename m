From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium,chromedriver: 136.0.7103.92 -> 136.0.7103.113
Date: Wed, 14 May 2025 23:08:30 +0000
Message-ID: <407085.c2881792230@nixpkgs.nixlore.dev>
In-Reply-To: <407085@nixpkgs.nixlore.dev>
References: <407085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407085#issuecomment-2881792230
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407085`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 47 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- pinnwand
- pinnwand.dist
- playwright-test
- puppeteer-cli
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/jcpilhmndmbgk8k85yhjddw88s6q3llj-vm-test-run-chromium-stable
# nix-build -A nixosTests.chromium --system aarch64-linux
/nix/store/cx3a1w2shva67ff0hm2m9qfcdgcnfcj0-vm-test-run-chromium-stable
~~~
