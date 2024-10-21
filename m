From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.319.1 -> 2.320.0
Date: Mon, 21 Oct 2024 23:21:10 +0000
Message-ID: <346347.c2427911250@nixpkgs.nixlore.dev>
In-Reply-To: <346347@nixpkgs.nixlore.dev>
References: <346347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346347#issuecomment-2427911250
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346347-to-release-24.05 origin/release-24.05
cd .worktree/backport-346347-to-release-24.05
git switch --create backport-346347-to-release-24.05
git cherry-pick -x 930f9daf233910fa4b6f1442d51c9a7be15deed1 bf1088cf5adc6bfeafbeec96960cfa61a93d3c4b
```
