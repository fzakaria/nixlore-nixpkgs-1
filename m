From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernels 2025-02-03
Date: Mon, 03 Feb 2025 19:39:03 +0000
Message-ID: <379164.c2631906747@nixpkgs.nixlore.dev>
In-Reply-To: <379164@nixpkgs.nixlore.dev>
References: <379164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379164#issuecomment-2631906747
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379164-to-release-24.11 origin/release-24.11
cd .worktree/backport-379164-to-release-24.11
git switch --create backport-379164-to-release-24.11
git cherry-pick -x 2c3fc4c71575868b72aa4c82a777fa5710c2b9ed 580ccd0ecc820494a77ec52c2e6e402cca180573 e9c363c6285a8d767dd51b96fba8bfe7c7985d96 1017c9f0ccf263fed38516f6f439d7f9a76306e6 32c81b7581b19fc3fa35049cdc0194b66a012537 faf8bf712dd8839b68d7853b73c311ad1eb6dca4 b49bd29d0fb39731fb06a78e487cd45015841813
```
