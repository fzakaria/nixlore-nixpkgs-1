From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rl-2411: fix version Grafana has been updated to
Date: Sat, 16 Nov 2024 20:21:56 +0000
Message-ID: <356528.c2480790133@nixpkgs.nixlore.dev>
In-Reply-To: <356528@nixpkgs.nixlore.dev>
References: <356528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356528#issuecomment-2480790133
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-356528-to-release-24.05 origin/release-24.05
cd .worktree/backport-356528-to-release-24.05
git switch --create backport-356528-to-release-24.05
git cherry-pick -x 3bad58ed018b67864ce11aa2888b7e6a16f4a9f4
```
