From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 6.4.1 -> 6.4.2
Date: Mon, 03 Jun 2024 22:25:42 +0000
Message-ID: <314701.c2146230234@nixpkgs.nixlore.dev>
In-Reply-To: <314701@nixpkgs.nixlore.dev>
References: <314701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314701#issuecomment-2146230234
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314701-to-release-23.11 origin/release-23.11
cd .worktree/backport-314701-to-release-23.11
git switch --create backport-314701-to-release-23.11
git cherry-pick -x 94b7be0442664d71b8e9fb94664df65a3a131038
```
