From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,ungoogled-}chromium: 119.0.6045.159 -> 119.0.6045.199
Date: Thu, 30 Nov 2023 22:04:54 +0000
Message-ID: <271033.r1758542280@nixpkgs.nixlore.dev>
In-Reply-To: <271033@nixpkgs.nixlore.dev>
References: <271033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271033#pullrequestreview-1758542280
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 271033` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist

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
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sharedown
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/6mpj0471ayg08j4wdb3vpgqfgqypc1vx-vm-test-run-chromium-ungoogled
/nix/store/jrzh3jk0mqam4zmblcs3pksi6avvwrfw-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
