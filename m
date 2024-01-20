From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Sat, 20 Jan 2024 15:59:15 +0000
Message-ID: <281871.c1902152482@nixpkgs.nixlore.dev>
In-Reply-To: <281871@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#issuecomment-1902152482
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281871-to-release-23.11 origin/release-23.11
cd .worktree/backport-281871-to-release-23.11
git switch --create backport-281871-to-release-23.11
git cherry-pick -x 0f91d9064b81379c9214e1f1582b5c1a1b6629e6 b7fa63b42b41b825e50757c68101a328ea157f2f 4133bb1bb0824e59a35b349c7be9f4994aaa30c1 279057b7791a051f520ff0e78aab001333bb1626 d32bb1112910e08ed4f0b56550ba16fc3208f8f5
```
