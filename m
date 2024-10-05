From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: allow building without plugin
Date: Sat, 05 Oct 2024 18:38:41 +0000
Message-ID: <296523.c2395153227@nixpkgs.nixlore.dev>
In-Reply-To: <296523@nixpkgs.nixlore.dev>
References: <296523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296523#issuecomment-2395153227
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-296523-to-release-24.05 origin/release-24.05
cd .worktree/backport-296523-to-release-24.05
git switch --create backport-296523-to-release-24.05
git cherry-pick -x ea4eb0d5743edddb8d92171a8505fb6209340772
```
