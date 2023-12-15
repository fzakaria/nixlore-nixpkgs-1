From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.1 -> 1.21.2
Date: Fri, 15 Dec 2023 08:36:23 +0000
Message-ID: <274246.c1857485814@nixpkgs.nixlore.dev>
In-Reply-To: <274246@nixpkgs.nixlore.dev>
References: <274246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274246#issuecomment-1857485814
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274246-to-release-23.11 origin/release-23.11
cd .worktree/backport-274246-to-release-23.11
git switch --create backport-274246-to-release-23.11
git cherry-pick -x 99c14aab26339a8ae94da9da197d54a1508a0af2
```
