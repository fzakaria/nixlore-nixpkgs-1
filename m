From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: change tests to an attrset
Date: Sat, 19 Oct 2024 16:13:16 +0000
Message-ID: <349768.c2424037022@nixpkgs.nixlore.dev>
In-Reply-To: <349768@nixpkgs.nixlore.dev>
References: <349768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349768#issuecomment-2424037022
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349768-to-release-24.05 origin/release-24.05
cd .worktree/backport-349768-to-release-24.05
git switch --create backport-349768-to-release-24.05
git cherry-pick -x f3a4421f274951117a13c4dc37ab78c2de51bd2c
```
