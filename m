From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: 129.0.2-1 -> 131.0.2-1
Date: Thu, 10 Oct 2024 12:16:15 +0000
Message-ID: <347690.c2404931787@nixpkgs.nixlore.dev>
In-Reply-To: <347690@nixpkgs.nixlore.dev>
References: <347690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347690#issuecomment-2404931787
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347690-to-release-24.05 origin/release-24.05
cd .worktree/backport-347690-to-release-24.05
git switch --create backport-347690-to-release-24.05
git cherry-pick -x 1cd96350c6fb0678aff11be0d02f7d9006b0fc0c
```
