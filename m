From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: 3.5.10 -> 3.5.11
Date: Sat, 16 Dec 2023 17:22:03 +0000
Message-ID: <273248.c1858875828@nixpkgs.nixlore.dev>
In-Reply-To: <273248@nixpkgs.nixlore.dev>
References: <273248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273248#issuecomment-1858875828
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273248-to-release-23.11 origin/release-23.11
cd .worktree/backport-273248-to-release-23.11
git switch --create backport-273248-to-release-23.11
git cherry-pick -x ad7d50a02f0cb532ffbc3c9b03ffa4f46f8be423
```
