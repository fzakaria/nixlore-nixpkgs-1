From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.41.1 -> 0.42.0
Date: Mon, 05 Aug 2024 21:02:06 +0000
Message-ID: <331906.c2269912363@nixpkgs.nixlore.dev>
In-Reply-To: <331906@nixpkgs.nixlore.dev>
References: <331906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331906#issuecomment-2269912363
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331906-to-release-24.05 origin/release-24.05
cd .worktree/backport-331906-to-release-24.05
git switch --create backport-331906-to-release-24.05
git cherry-pick -x e787df99a3d80c4efd3dd162b23cb760bc492378
```
