From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garnet: 1.0.48 -> 1.0.50
Date: Sun, 12 Jan 2025 01:00:50 +0000
Message-ID: <372851.c2585509426@nixpkgs.nixlore.dev>
In-Reply-To: <372851@nixpkgs.nixlore.dev>
References: <372851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372851#issuecomment-2585509426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372851-to-release-24.11 origin/release-24.11
cd .worktree/backport-372851-to-release-24.11
git switch --create backport-372851-to-release-24.11
git cherry-pick -x 9c990e1076319bc34c7f31d2919ae3f2aadc5594
```
