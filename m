From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.92.1 -> 1.92.2
Date: Sat, 17 Aug 2024 13:00:48 +0000
Message-ID: <334921.c2294853356@nixpkgs.nixlore.dev>
In-Reply-To: <334921@nixpkgs.nixlore.dev>
References: <334921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334921#issuecomment-2294853356
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334921-to-release-24.05 origin/release-24.05
cd .worktree/backport-334921-to-release-24.05
git switch --create backport-334921-to-release-24.05
git cherry-pick -x 8e75f95b3f74ed8815ccbaaecebb1685b5f6ab6b
```
