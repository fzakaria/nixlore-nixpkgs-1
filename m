From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.44.0 -> 1.44.3
Date: Sun, 24 Mar 2024 16:21:21 +0000
Message-ID: <288620.c2016859493@nixpkgs.nixlore.dev>
In-Reply-To: <288620@nixpkgs.nixlore.dev>
References: <288620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288620#issuecomment-2016859493
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288620-to-release-23.11 origin/release-23.11
cd .worktree/backport-288620-to-release-23.11
git switch --create backport-288620-to-release-23.11
git cherry-pick -x 9d955937101c7a7a2109bdbbaa69b537638a2775
```
