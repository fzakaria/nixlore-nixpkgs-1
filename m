From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: 1.16.1 -> 1.16.2
Date: Sun, 06 Jul 2025 10:14:50 +0000
Message-ID: <422571.c3041287327@nixpkgs.nixlore.dev>
In-Reply-To: <422571@nixpkgs.nixlore.dev>
References: <422571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422571#issuecomment-3041287327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422571-to-release-25.05 origin/release-25.05
cd .worktree/backport-422571-to-release-25.05
git switch --create backport-422571-to-release-25.05
git cherry-pick -x e11c73cf933569410f99035ac097449df0055369
```
