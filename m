From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad_1_5: 1.5.13 -> 1.5.15, nomad_1_6: 1.6.6 -> 1.6.8
Date: Sun, 18 Feb 2024 11:23:01 +0000
Message-ID: <289588.c1951184898@nixpkgs.nixlore.dev>
In-Reply-To: <289588@nixpkgs.nixlore.dev>
References: <289588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289588#issuecomment-1951184898
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289588-to-release-23.11 origin/release-23.11
cd .worktree/backport-289588-to-release-23.11
git switch --create backport-289588-to-release-23.11
git cherry-pick -x d576a0f9de4dd3deb6cad4a25682fd0a43a06a61 fe86b6c863aee32d246ee5de79feab8d4dc0b410
```
