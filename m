From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 135.0.7049.114 -> 136.0.7103.59
Date: Wed, 30 Apr 2025 03:29:40 +0000
Message-ID: <402947.c2840710646@nixpkgs.nixlore.dev>
In-Reply-To: <402947@nixpkgs.nixlore.dev>
References: <402947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402947#issuecomment-2840710646
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402947`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- aider-chat-full
- aider-chat-full.dist
- archivebox
- archivebox.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 1 package failed to build:

- gotenberg

  :white_check_mark: 44 packages built:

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

Note that `gotenberg` is already broken: https://hydra.nixos.org/build/295620789

~~~bash
# nix-build -A stable nixos/tests/chromium.nix --system x86_64-linux
/nix/store/328ms880f69gkw5pdkx2nrjlipn04s19-vm-test-run-chromium-stable

# nix-build -A stable nixos/tests/chromium.nix --system aarch64-linux
/nix/store/0c0cwlsbdnanf3bglqwc6yik974j1i9w-vm-test-run-chromium-stable
~~~
