From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] {chromedriver,chromium}: 122.0.6261.57 -> 122.0.6261.69, ungoogled-chromium: 121.0.6167.184-1 -> 122.0.6261.69-1
Date: Sat, 24 Feb 2024 22:52:13 +0000
Message-ID: <291181.r1899577597@nixpkgs.nixlore.dev>
In-Reply-To: <291181@nixpkgs.nixlore.dev>
References: <291181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291181#pullrequestreview-1899577597
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 291181` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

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
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
23.11-3781-g8ac3c864c3508c5fd8841db1d71addb613d28a39
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/8cfkc06c54zil0mwqs1fhwl31gqjdac7-vm-test-run-chromium-ungoogled
/nix/store/m5132wzssbqsx07b3xda7iyx4vj9nfba-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
