From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {chromedriver,chromium}: 122.0.6261.57 -> 122.0.6261.69, ungoogled-chromium: 121.0.6167.184-1 -> 122.0.6261.69-1
Date: Sat, 24 Feb 2024 15:59:22 +0000
Message-ID: <290980.r1899525698@nixpkgs.nixlore.dev>
In-Reply-To: <290980@nixpkgs.nixlore.dev>
References: <290980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290980#pullrequestreview-1899525698
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 290980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist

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
24.05-pre-36308-g7fab1e2013ac024a3c8515d05bdb55a233f218fd
# nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/vbxqml0fcmk5x8bvf7m2mz71zl29h51z-vm-test-run-chromium-ungoogled
/nix/store/k7r9fl8lahf37ygl07l00zpfwjyf8chf-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
