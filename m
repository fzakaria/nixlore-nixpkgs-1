From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.66.0 -> 1.66.1
Date: Mon, 13 May 2024 06:41:48 +0000
Message-ID: <310446.c2106769002@nixpkgs.nixlore.dev>
In-Reply-To: <310446@nixpkgs.nixlore.dev>
References: <310446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310446#issuecomment-2106769002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310446-to-release-23.11 origin/release-23.11
cd .worktree/backport-310446-to-release-23.11
git switch --create backport-310446-to-release-23.11
git cherry-pick -x 308965944a3a94c87514492290aee9b4054dc429
```
