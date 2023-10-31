From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.4.7 -> 0.5.1
Date: Tue, 31 Oct 2023 08:10:20 +0000
Message-ID: <264401.c1786706305@nixpkgs.nixlore.dev>
In-Reply-To: <264401@nixpkgs.nixlore.dev>
References: <264401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264401#issuecomment-1786706305
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264401-to-release-23.05 origin/release-23.05
cd .worktree/backport-264401-to-release-23.05
git checkout -b backport-264401-to-release-23.05
ancref=$(git merge-base d56f3b6afb9600a0d0de7d971db46dd123bd5acb 50d4288307d27bad3193dc28f82ca91f8f4b20c3)
git cherry-pick -x $ancref..50d4288307d27bad3193dc28f82ca91f8f4b20c3
```
