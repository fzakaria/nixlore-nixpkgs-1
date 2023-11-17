From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,ungoogled-}chromium: 119.0.6045.123 -> 119.0.6045.159
Date: Fri, 17 Nov 2023 21:50:08 +0000
Message-ID: <268005.c1817152756@nixpkgs.nixlore.dev>
In-Reply-To: <268005@nixpkgs.nixlore.dev>
References: <268005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268005#issuecomment-1817152756
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-268005-to-release-23.05 origin/release-23.05
cd .worktree/backport-268005-to-release-23.05
git switch --create backport-268005-to-release-23.05
git cherry-pick -x be18e0d37a7e1d4bd51ae33ba8481b72f65f897c b105acfc31c89a3d54bef8b749dd7bf9fcef5bee
```
