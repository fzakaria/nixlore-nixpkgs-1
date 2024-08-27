From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_29-bin: mark as insecure because it's EOL, electron-source.electron_29: remove as it's EOL
Date: Tue, 27 Aug 2024 19:16:34 +0000
Message-ID: <335850.c2313327916@nixpkgs.nixlore.dev>
In-Reply-To: <335850@nixpkgs.nixlore.dev>
References: <335850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335850#issuecomment-2313327916
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335850-to-release-24.05 origin/release-24.05
cd .worktree/backport-335850-to-release-24.05
git switch --create backport-335850-to-release-24.05
git cherry-pick -x 39f4f0877bcbd5c7ad569e203e1b8d6feaa683d6 fd911150a24ccb9ec4594bba2f9c4062bc23d990
```
