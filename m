From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] {chromedriver,chromium}: 122.0.6261.69 -> 122.0.6261.94
Date: Wed, 28 Feb 2024 20:37:20 +0000
Message-ID: <292104.r1907379525@nixpkgs.nixlore.dev>
In-Reply-To: <292104@nixpkgs.nixlore.dev>
References: <292104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292104#pullrequestreview-1907379525
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 292104` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
23.11-3878-gc8e74c2f83fe12b4e5a8bd1abbc090575b0f7611
# nix-build -A stable
/nix/store/jim1srgrk2drpackv8q4qn6vmaywmmdh-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
