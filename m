From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: 0.9.70 -> 0.9.72
Date: Sat, 25 May 2024 07:15:17 +0000
Message-ID: <314494.c2131014568@nixpkgs.nixlore.dev>
In-Reply-To: <314494@nixpkgs.nixlore.dev>
References: <314494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314494#issuecomment-2131014568
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314494-to-release-23.11 origin/release-23.11
cd .worktree/backport-314494-to-release-23.11
git switch --create backport-314494-to-release-23.11
git cherry-pick -x 2891bbdefa446a06bcec1c6ee2bfbb717bc95149
```
