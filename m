From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix darwin build
Date: Thu, 10 Oct 2024 12:05:10 +0000
Message-ID: <346727.c2404909442@nixpkgs.nixlore.dev>
In-Reply-To: <346727@nixpkgs.nixlore.dev>
References: <346727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346727#issuecomment-2404909442
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346727-to-release-24.05 origin/release-24.05
cd .worktree/backport-346727-to-release-24.05
git switch --create backport-346727-to-release-24.05
git cherry-pick -x d22149100ec58a7994ce02cf9a0cf2e3692490f6
```
