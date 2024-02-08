From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] chromium: 121.0.6167.139 -> 121.0.6167.160
Date: Thu, 08 Feb 2024 11:24:39 +0000
Message-ID: <287075.r1869917266@nixpkgs.nixlore.dev>
In-Reply-To: <287075@nixpkgs.nixlore.dev>
References: <287075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287075#pullrequestreview-1869917266
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 287075` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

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
- sharedown
- sitespeed-io
- vhs
- wayback

---

~~~bash
# git describe --abbrev=40
23.11-3158-g88d128f5f35be5d405fe874495604f3f29350a5f
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/jvs9blhghizcwcr9zlid9pw97j789pvr-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
