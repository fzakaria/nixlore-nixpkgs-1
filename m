From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "imagemagick: 7.1.1-19 -> 7.1.1-20"
Date: Mon, 30 Oct 2023 07:27:38 +0000
Message-ID: <263183.c1784619880@nixpkgs.nixlore.dev>
In-Reply-To: <263183@nixpkgs.nixlore.dev>
References: <263183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263183#issuecomment-1784619880
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263183-to-release-23.05 origin/release-23.05
cd .worktree/backport-263183-to-release-23.05
git checkout -b backport-263183-to-release-23.05
ancref=$(git merge-base 2b6a33e0604e979a2240308b5b347840b6c01040 99971b2fe7bf296fb8d86026bd4924d351c958e5)
git cherry-pick -x $ancref..99971b2fe7bf296fb8d86026bd4924d351c958e5
```
