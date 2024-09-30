From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundsource: 5.6.3 -> 5.7.1
Date: Mon, 30 Sep 2024 22:17:26 +0000
Message-ID: <344186.c2384278730@nixpkgs.nixlore.dev>
In-Reply-To: <344186@nixpkgs.nixlore.dev>
References: <344186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344186#issuecomment-2384278730
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344186-to-release-24.05 origin/release-24.05
cd .worktree/backport-344186-to-release-24.05
git switch --create backport-344186-to-release-24.05
git cherry-pick -x 07b7037d68b14cb449476b9bb0fa0a3e33a3b62d 7e385c28352118a4489e112917eaebd9da493257 9dfd48b9ab1703a99f4649671a07b742ff6f2b4f
```
