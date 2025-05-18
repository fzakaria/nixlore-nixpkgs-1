From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.12.2 -> 4.12.3
Date: Sun, 18 May 2025 16:24:46 +0000
Message-ID: <407911.c2889082994@nixpkgs.nixlore.dev>
In-Reply-To: <407911@nixpkgs.nixlore.dev>
References: <407911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407911#issuecomment-2889082994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407911-to-release-24.11 origin/release-24.11
cd .worktree/backport-407911-to-release-24.11
git switch --create backport-407911-to-release-24.11
git cherry-pick -x 4d628d83ab4be86c093ef91998e94539f7689346
```
