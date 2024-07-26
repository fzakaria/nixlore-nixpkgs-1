From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,chromedriver: 126.0.6478.182 -> 127.0.6533.72
Date: Fri, 26 Jul 2024 11:29:04 +0000
Message-ID: <330023.c2252563325@nixpkgs.nixlore.dev>
In-Reply-To: <330023@nixpkgs.nixlore.dev>
References: <330023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330023#issuecomment-2252563325
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330023` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gotenberg

  20 packages built:

- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- flaresolverr
- grafana-kiosk
- mermaid-cli
- mermaid-filter
- percollate
- playwright-test
- puppeteer-cli
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

~~~bash
# git describe --abbrev=40
24.11-pre-27603-g9cb99744c338ed8c6b53bcda61b2fb5c77d4563a
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/cbn1m8bb2xgkdzdcgi4pjfj4dkjhb0db-vm-test-run-chromium-stable
~~~
