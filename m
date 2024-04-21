From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.440.2 -> 2.440.3
Date: Sun, 21 Apr 2024 11:56:16 +0000
Message-ID: <304884.c2068017263@nixpkgs.nixlore.dev>
In-Reply-To: <304884@nixpkgs.nixlore.dev>
References: <304884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304884#issuecomment-2068017263
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-304884-to-release-23.11 origin/release-23.11
cd .worktree/backport-304884-to-release-23.11
git switch --create backport-304884-to-release-23.11
git cherry-pick -x 633a082e22b9b10bee42c05fefcb27c73644b41c
```
