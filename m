From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] {ungoogled-,}chromium: 123.0.6312.86 -> 123.0.6312.105
Date: Thu, 04 Apr 2024 14:06:59 +0000
Message-ID: <301394.c2037314983@nixpkgs.nixlore.dev>
In-Reply-To: <301394@nixpkgs.nixlore.dev>
References: <301394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301394#issuecomment-2037314983
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301394` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  20 packages built:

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

~~~bash
# git describe --abbrev=40
23.11-4880-g62c8d691d53d7fd9cd32aa7e4908ff15696b05b7
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/pgr0wjx928clvkmp1qj7f1gmiv6pw7fm-vm-test-run-chromium-stable
/nix/store/7vgnyvzm9m09lczm6d1j90p14c1ijwbx-vm-test-run-chromium-ungoogled
~~~
