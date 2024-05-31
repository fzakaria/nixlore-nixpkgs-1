From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Fri, 31 May 2024 09:02:18 +0000
Message-ID: <314893.c2141547993@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#issuecomment-2141547993
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314893-to-release-24.05 origin/release-24.05
cd .worktree/backport-314893-to-release-24.05
git switch --create backport-314893-to-release-24.05
git cherry-pick -x 7d150337d115ad9c588d351d755ff47231ca5a9a f177c2d46fdec2acc0ceb2ea7f590c0609e93107 820a0fea9e8fb9c64746affb200dd18b99632a57
```
