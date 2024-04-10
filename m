From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.426.3 -> 2.440.1
Date: Wed, 10 Apr 2024 18:50:54 +0000
Message-ID: <290430.c2048224213@nixpkgs.nixlore.dev>
In-Reply-To: <290430@nixpkgs.nixlore.dev>
References: <290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290430#issuecomment-2048224213
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290430-to-release-23.11 origin/release-23.11
cd .worktree/backport-290430-to-release-23.11
git switch --create backport-290430-to-release-23.11
git cherry-pick -x 7c55954843c9ab9ca04f709e34277fc410c553e3
```
