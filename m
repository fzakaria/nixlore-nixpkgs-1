From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.46.04 -> 0.47.06
Date: Mon, 11 Nov 2024 23:00:44 +0000
Message-ID: <353534.c2469251530@nixpkgs.nixlore.dev>
In-Reply-To: <353534@nixpkgs.nixlore.dev>
References: <353534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353534#issuecomment-2469251530
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-353534-to-release-24.05 origin/release-24.05
cd .worktree/backport-353534-to-release-24.05
git switch --create backport-353534-to-release-24.05
git cherry-pick -x 1bc2a95e43facf3ccb1e4735c6dd51e2f6aeb081
```
