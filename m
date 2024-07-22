From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 22.0.0 -> 23.0.1
Date: Mon, 22 Jul 2024 21:27:51 +0000
Message-ID: <329228.c2243844908@nixpkgs.nixlore.dev>
In-Reply-To: <329228@nixpkgs.nixlore.dev>
References: <329228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329228#issuecomment-2243844908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329228-to-release-24.05 origin/release-24.05
cd .worktree/backport-329228-to-release-24.05
git switch --create backport-329228-to-release-24.05
git cherry-pick -x 4acb6adf1d0fdf788007ab5cc62570930f287201
```
