From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2025.101.0 -> 2025.118.2
Date: Tue, 21 Jan 2025 14:58:49 +0000
Message-ID: <374990.c2604967086@nixpkgs.nixlore.dev>
In-Reply-To: <374990@nixpkgs.nixlore.dev>
References: <374990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374990#issuecomment-2604967086
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374990-to-release-24.11 origin/release-24.11
cd .worktree/backport-374990-to-release-24.11
git switch --create backport-374990-to-release-24.11
git cherry-pick -x d17d9b69f4fc39222cc1ef551058ac75de280e27 bcec2d6bf1e460a5c0a5d21e41fe6c2bd161b722
```
