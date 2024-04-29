From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 29 Apr 2024 11:48:30 +0000
Message-ID: <302759.c2082513716@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2082513716
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not gonna work, since playwright is using baked in version and playwright is written for the baked in version of browsers and not the one in nixpkgs.

Their docs say they use open source version of chromium browser https://playwright.dev/docs/browsers#chromium so it should work just fine with the same version from nixpkgs 

Other browsers indeed have playwright specific patches https://github.com/microsoft/playwright/tree/main/browser_patches
