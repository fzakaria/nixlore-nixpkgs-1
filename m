From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.66.115 -> 1.66.118
Date: Sat, 08 Jun 2024 09:28:09 +0000
Message-ID: <316407.c2155891333@nixpkgs.nixlore.dev>
In-Reply-To: <316407@nixpkgs.nixlore.dev>
References: <316407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316407#issuecomment-2155891333
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-316407-to-release-23.11 origin/release-23.11
cd .worktree/backport-316407-to-release-23.11
git switch --create backport-316407-to-release-23.11
git cherry-pick -x f0c6b1752868a779d96f6da7c472a60e0fb0038e
```
