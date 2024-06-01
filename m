From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sat, 01 Jun 2024 19:36:16 +0000
Message-ID: <302759.c2143560827@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2143560827
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for working on this! Question, how can we use `playwright-test` with this patch? Before, in a `nix-shell -p playwright-test`, we could put `import { test } from "@playwright/test";` in a `.test.ts` file and then run it with `playwright test`.  However, that now causes a `MODULE_NOT_FOUND` error (`Error: Cannot find module '@playwright/test'`).
