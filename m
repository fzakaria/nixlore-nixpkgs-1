From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.playwright: fix darwin build
Date: Fri, 01 Dec 2023 12:15:22 +0000
Message-ID: <271435.c1836023687@nixpkgs.nixlore.dev>
In-Reply-To: <271435@nixpkgs.nixlore.dev>
References: <271435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271435#issuecomment-1836023687
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271435` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- python310Packages.batchspawner
- python310Packages.batchspawner.dist
- python310Packages.dockerspawner
- python310Packages.dockerspawner.dist
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-ldapauthenticator.dist
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-systemdspawner.dist
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterhub-tmpauthenticator.dist
- python310Packages.jupyterhub.dist
- python310Packages.oauthenticator
- python310Packages.oauthenticator.dist
- python311Packages.batchspawner
- python311Packages.batchspawner.dist
- python311Packages.dockerspawner
- python311Packages.dockerspawner.dist
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-systemdspawner.dist
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterhub-tmpauthenticator.dist
- python311Packages.jupyterhub.dist
- python311Packages.oauthenticator
- python311Packages.oauthenticator.dist

  4 packages failed to build:

- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist

  14 packages built:

- changedetection-io
- changedetection-io.dist
- pentestgpt
- pentestgpt.dist
- playwright (python311Packages.playwright)
- playwright.dist (python311Packages.playwright.dist)
- python310Packages.playwright
- python310Packages.playwright.dist
- python310Packages.pycookiecheat
- python310Packages.pycookiecheat.dist
- python311Packages.pycookiecheat
- python311Packages.pycookiecheat.dist
- shot-scraper
- shot-scraper.dist
