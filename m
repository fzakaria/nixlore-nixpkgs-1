From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-linux: 0.11.3 -> 0.11.4
Date: Mon, 27 May 2024 15:04:27 +0000
Message-ID: <314984.c2133661320@nixpkgs.nixlore.dev>
In-Reply-To: <314984@nixpkgs.nixlore.dev>
References: <314984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314984#issuecomment-2133661320
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314984-to-release-23.11 origin/release-23.11
cd .worktree/backport-314984-to-release-23.11
git switch --create backport-314984-to-release-23.11
git cherry-pick -x a5e81ceadd8b6cc8fbb649b135d59b80d53726e2
```
