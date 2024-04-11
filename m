From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromedriver,{,ungoogled-}chromium: 123.0.6312.{86,105} -> 123.0.6312.122
Date: Thu, 11 Apr 2024 21:57:28 +0000
Message-ID: <303377.r1995551289@nixpkgs.nixlore.dev>
In-Reply-To: <303377@nixpkgs.nixlore.dev>
References: <303377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303377#pullrequestreview-1995551289
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 303377` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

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
- single-file-cli
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
24.05-pre-59285-gf59f29659e1db1130f87936ef9f2a11a71b3a99c

# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/n0c326jbf1rgclf6sl46dacqb7bkblas-vm-test-run-chromium-stable
/nix/store/x7q05bbc1jmnnpinnvls7yhy0hhvqnif-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
