From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Tue, 09 Jan 2024 21:31:01 +0000
Message-ID: <279487.c1883828144@nixpkgs.nixlore.dev>
In-Reply-To: <279487@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#issuecomment-1883828144
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279487-to-release-23.11 origin/release-23.11
cd .worktree/backport-279487-to-release-23.11
git switch --create backport-279487-to-release-23.11
git cherry-pick -x df62c3c87f35cd50d6ee20ea92900bb03ad827c9 5f3aad00ffc0a769a1ccc5b3b521221aa5e5d809 d7253bea6d7366987acce31c2c2355ffbdf389b4
```
