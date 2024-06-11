From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check-nix-format: enforce for PHP
Date: Tue, 11 Jun 2024 06:13:42 +0000
Message-ID: <309112.c2159876914@nixpkgs.nixlore.dev>
In-Reply-To: <309112@nixpkgs.nixlore.dev>
References: <309112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309112#issuecomment-2159876914
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-309112-to-release-23.11 origin/release-23.11
cd .worktree/backport-309112-to-release-23.11
git switch --create backport-309112-to-release-23.11
git cherry-pick -x c759efa5e7f825913f9a69ef20f025f50f56dc4d 75ae7621330ff8db944ce4dff4374e182d5d151f
```
