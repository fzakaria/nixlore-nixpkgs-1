From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 14 May 2024 13:36:04 +0000
Message-ID: <290715.c2110266245@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2110266245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also interested in checking [the issue I experienced](https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2101585758) with [bash-language-server](https://github.com/bash-lsp/bash-language-server), with nodejs 18.

Currently I see a few blockers for this PR:

- [x] Better naming for the `fetchPnpmDeps*` attributes.
- [x] Ability to override nodejs version used by pnpm.
- [x] Package `pnpm` separately, not via an override to nodePackages ([this comment](https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1597682901)).
- [ ] Verify that the new packages we want to use this fetcher for, work with it - bash-language-server, [webdriverio](https://github.com/NixOS/nixpkgs/pull/290867), and optionally: [surrealist](https://github.com/NixOS/nixpkgs/pull/307031).
