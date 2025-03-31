From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.7.0 -> 4.8.0
Date: Mon, 31 Mar 2025 14:13:40 +0000
Message-ID: <394150.c2766378099@nixpkgs.nixlore.dev>
In-Reply-To: <394150@nixpkgs.nixlore.dev>
References: <394150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394150#issuecomment-2766378099
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394150-to-release-24.11 origin/release-24.11
cd .worktree/backport-394150-to-release-24.11
git switch --create backport-394150-to-release-24.11
git cherry-pick -x 9d7c1491c72868101b8805f54d8891597677f867
```
