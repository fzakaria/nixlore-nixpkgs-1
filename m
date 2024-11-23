From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: fix meta.platforms
Date: Sat, 23 Nov 2024 13:20:56 +0000
Message-ID: <358415.c2495477982@nixpkgs.nixlore.dev>
In-Reply-To: <358415@nixpkgs.nixlore.dev>
References: <358415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358415#issuecomment-2495477982
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358415-to-release-24.11 origin/release-24.11
cd .worktree/backport-358415-to-release-24.11
git switch --create backport-358415-to-release-24.11
git cherry-pick -x 30b3b966c70bf343cba9500bb4519673f423795c
```
