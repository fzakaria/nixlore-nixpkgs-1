From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_6: 1.6.4 -> 1.6.5
Date: Sun, 18 Feb 2024 11:17:19 +0000
Message-ID: <274234.c1951176168@nixpkgs.nixlore.dev>
In-Reply-To: <274234@nixpkgs.nixlore.dev>
References: <274234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274234#issuecomment-1951176168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274234-to-release-23.11 origin/release-23.11
cd .worktree/backport-274234-to-release-23.11
git switch --create backport-274234-to-release-23.11
git cherry-pick -x 5ff9ae71ff2afef9c5c07935588516619c5d27f7
```
