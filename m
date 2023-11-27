From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add mainProgram
Date: Mon, 27 Nov 2023 12:58:26 +0000
Message-ID: <270366.c1827786915@nixpkgs.nixlore.dev>
In-Reply-To: <270366@nixpkgs.nixlore.dev>
References: <270366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270366#issuecomment-1827786915
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270366-to-release-23.11 origin/release-23.11
cd .worktree/backport-270366-to-release-23.11
git switch --create backport-270366-to-release-23.11
git cherry-pick -x 41974d5ed904a364dcf2f6251b1a25bb5aaa77c1
```
