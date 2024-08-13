From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Tue, 13 Aug 2024 14:30:21 +0000
Message-ID: <334206.c2286405004@nixpkgs.nixlore.dev>
In-Reply-To: <334206@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#issuecomment-2286405004
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334206-to-release-24.05 origin/release-24.05
cd .worktree/backport-334206-to-release-24.05
git switch --create backport-334206-to-release-24.05
git cherry-pick -x d61c03fe460f6349e5173e007fb2b678c33bed36 e9761ca2ae6c793ad3578444b5644bbdbcd0d607 873934134d0a0b237aa39a3ed31521d7a2df8326
```
