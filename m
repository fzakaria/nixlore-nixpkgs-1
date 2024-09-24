From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Tue, 24 Sep 2024 01:31:26 +0000
Message-ID: <319348.c2369923541@nixpkgs.nixlore.dev>
In-Reply-To: <319348@nixpkgs.nixlore.dev>
References: <319348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348#issuecomment-2369923541
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319348-to-release-24.05 origin/release-24.05
cd .worktree/backport-319348-to-release-24.05
git switch --create backport-319348-to-release-24.05
git cherry-pick -x 70cf12a6d7a7eb86a0ba05f2ad703cfe76e19c28 564a6e61a0e0c6df9eda3baf78071ed59f722248 0c9cb0041ba1835fe630d015be292cfc75922761
```
