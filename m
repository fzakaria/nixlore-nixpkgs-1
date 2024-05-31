From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 4.9.0 -> 4.9.1
Date: Fri, 31 May 2024 22:47:08 +0000
Message-ID: <315780.c2143069684@nixpkgs.nixlore.dev>
In-Reply-To: <315780@nixpkgs.nixlore.dev>
References: <315780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315780#issuecomment-2143069684
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-315780-to-release-23.11 origin/release-23.11
cd .worktree/backport-315780-to-release-23.11
git switch --create backport-315780-to-release-23.11
git cherry-pick -x 4dd185ece59a204902959928d9e8f6e1be624352
```
