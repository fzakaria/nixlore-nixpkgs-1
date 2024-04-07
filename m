From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: 0.44.1 -> 0.46.0
Date: Sun, 07 Apr 2024 17:29:19 +0000
Message-ID: <300108.c2041538350@nixpkgs.nixlore.dev>
In-Reply-To: <300108@nixpkgs.nixlore.dev>
References: <300108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300108#issuecomment-2041538350
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-300108-to-release-23.11 origin/release-23.11
cd .worktree/backport-300108-to-release-23.11
git switch --create backport-300108-to-release-23.11
git cherry-pick -x c949c1cacdafa109ba98a034883d79950d0baf26 af7b0f1bd82f3cd31b0f01013d6f9c40482812df 3f3b3e4705095dce941faba20506c1fc3aff0098 f0fde0f8ce015063ace056ca0a35e322693e281e
```
