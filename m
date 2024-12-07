From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.20 -> 3.9.21; python310: 3.10.15 -> 3.10.16
Date: Sat, 07 Dec 2024 08:04:53 +0000
Message-ID: <362261.c2525001960@nixpkgs.nixlore.dev>
In-Reply-To: <362261@nixpkgs.nixlore.dev>
References: <362261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362261#issuecomment-2525001960
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-362261-to-release-24.05 origin/release-24.05
cd .worktree/backport-362261-to-release-24.05
git switch --create backport-362261-to-release-24.05
git cherry-pick -x 239c4467200aa9dc29cd2ffac75e33a984915678 ce5d74fbbafd709e0f75f55462c8f6ba622d0b79
```
