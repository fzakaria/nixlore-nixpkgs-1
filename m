From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron_29: 29.4.4 -> 29.4.5
Date: Wed, 24 Jul 2024 09:11:49 +0000
Message-ID: <328398.c2247317090@nixpkgs.nixlore.dev>
In-Reply-To: <328398@nixpkgs.nixlore.dev>
References: <328398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328398#issuecomment-2247317090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328398-to-release-24.05 origin/release-24.05
cd .worktree/backport-328398-to-release-24.05
git switch --create backport-328398-to-release-24.05
git cherry-pick -x fa5a1ed4dfd707f70eb4e884cdd139501482a767 acef9fd015cea23e3d8196f95240d71aa12e1e29 5c31ee6b23a06da40bf2dfc9017a60308a4adc53
```
