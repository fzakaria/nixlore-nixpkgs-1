From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: 6.17 -> 6.18
Date: Sun, 28 Jan 2024 12:22:53 +0000
Message-ID: <284193.c1913578530@nixpkgs.nixlore.dev>
In-Reply-To: <284193@nixpkgs.nixlore.dev>
References: <284193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284193#issuecomment-1913578530
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284193-to-release-23.11 origin/release-23.11
cd .worktree/backport-284193-to-release-23.11
git switch --create backport-284193-to-release-23.11
git cherry-pick -x 15c0e830d8dab9e094ad013314c9eece45700320
```
