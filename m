From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6: 6.0.414 -> 6.0.416, dotnet-sdk: 7.0.401 -> 7.0.403, dotnet-sdk_8: 8.0.100-rc.1.23455.8 -> 8.0.100-rc.2.23502.2
Date: Sun, 29 Oct 2023 10:27:27 +0000
Message-ID: <261689.c1784059288@nixpkgs.nixlore.dev>
In-Reply-To: <261689@nixpkgs.nixlore.dev>
References: <261689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261689#issuecomment-1784059288
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-261689-to-release-23.05 origin/release-23.05
cd .worktree/backport-261689-to-release-23.05
git checkout -b backport-261689-to-release-23.05
ancref=$(git merge-base 23e72d38caf82cb8f38bcdf035153cac5891a047 62d00016218b818defcce35fe598e8628d003c3c)
git cherry-pick -x $ancref..62d00016218b818defcce35fe598e8628d003c3c
```
