From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: 7.4.0 -> 7.7.0
Date: Thu, 05 Dec 2024 14:30:04 +0000
Message-ID: <361890.c2520481734@nixpkgs.nixlore.dev>
In-Reply-To: <361890@nixpkgs.nixlore.dev>
References: <361890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361890#issuecomment-2520481734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361890-to-release-24.11 origin/release-24.11
cd .worktree/backport-361890-to-release-24.11
git switch --create backport-361890-to-release-24.11
git cherry-pick -x 609cc0dfead621fcc5a3ce0dc114fb919c4d0197
```
