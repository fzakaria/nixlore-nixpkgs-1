From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: support v29 binary option
Date: Tue, 02 Apr 2024 11:09:08 +0000
Message-ID: <296218.c2031721233@nixpkgs.nixlore.dev>
In-Reply-To: <296218@nixpkgs.nixlore.dev>
References: <296218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296218#issuecomment-2031721233
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-296218-to-release-23.11 origin/release-23.11
cd .worktree/backport-296218-to-release-23.11
git switch --create backport-296218-to-release-23.11
git cherry-pick -x 9582ebf3c48c740544e42fceac71c2af10838a13
```
