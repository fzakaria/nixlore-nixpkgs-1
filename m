From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: 1.38.0-48670 -> 1.40.0-49176
Date: Sat, 27 Apr 2024 05:44:15 +0000
Message-ID: <306817.c2080375102@nixpkgs.nixlore.dev>
In-Reply-To: <306817@nixpkgs.nixlore.dev>
References: <306817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306817#issuecomment-2080375102
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-306817-to-release-23.11 origin/release-23.11
cd .worktree/backport-306817-to-release-23.11
git switch --create backport-306817-to-release-23.11
git cherry-pick -x c8b21b8be933811a0851930be312f246f64d5f3b
```
