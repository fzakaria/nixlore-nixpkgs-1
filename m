From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Fri, 01 Nov 2024 10:41:55 +0000
Message-ID: <350751.c2451673130@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#issuecomment-2451673130
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have been flagged in open PRs that use `pnpmWorkspace`; #340035 was just merged and this will likely break in `master`. Raised #352830 to fix it.

We don't really have tooling to find PRs that utilize `pnpm.fetchDeps`/`pnpm.configHook` currently. We tried our best previously with a change to pnpm store hashes but even missed a few PRs there
