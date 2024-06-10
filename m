From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 126.0-1 -> 126.0.1-1
Date: Mon, 10 Jun 2024 19:28:00 +0000
Message-ID: <316032.c2159133802@nixpkgs.nixlore.dev>
In-Reply-To: <316032@nixpkgs.nixlore.dev>
References: <316032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316032#issuecomment-2159133802
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-316032-to-release-23.11 origin/release-23.11
cd .worktree/backport-316032-to-release-23.11
git switch --create backport-316032-to-release-23.11
git cherry-pick -x 82c3726b76c025d6b6f6e5d8cecb59008a3a21be
```
