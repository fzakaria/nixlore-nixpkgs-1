From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 122.0.6261.111 -> 122.0.6261.128, chromedriver: 122.0.6261.94 -> 122.0.6261.128
Date: Wed, 13 Mar 2024 22:46:02 +0000
Message-ID: <295630.c1996017862@nixpkgs.nixlore.dev>
In-Reply-To: <295630@nixpkgs.nixlore.dev>
References: <295630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295630#issuecomment-1996017862
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295630` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/awj7fvj9s14y1av7b82lls5nfxk8qvy9-vm-test-run-chromium-stable
~~~
