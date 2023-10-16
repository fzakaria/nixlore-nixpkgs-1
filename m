From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Mon, 16 Oct 2023 11:39:48 +0000
Message-ID: <261285.c1764285464@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1764285464
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-261285-to-release-23.05 origin/release-23.05
cd .worktree/backport-261285-to-release-23.05
git checkout -b backport-261285-to-release-23.05
ancref=$(git merge-base bb537a38dd8f0d292c34dad12f9fd84ffa600063 97738d7a1715d8022fd9d6e11e45586a56d9bdec)
git cherry-pick -x $ancref..97738d7a1715d8022fd9d6e11e45586a56d9bdec
```
