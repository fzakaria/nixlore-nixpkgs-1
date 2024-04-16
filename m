From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma: make options work for 23.11 state
Date: Tue, 16 Apr 2024 13:14:26 +0000
Message-ID: <304547.c2059065541@nixpkgs.nixlore.dev>
In-Reply-To: <304547@nixpkgs.nixlore.dev>
References: <304547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304547#issuecomment-2059065541
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-304547-to-release-23.11 origin/release-23.11
cd .worktree/backport-304547-to-release-23.11
git switch --create backport-304547-to-release-23.11
git cherry-pick -x 8a1dbedde5d596103cf7929b7286a2ba3535d8ea
```
