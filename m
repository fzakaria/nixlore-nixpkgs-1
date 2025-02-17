From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 134.0.1-1 -> 135.0-1
Date: Mon, 17 Feb 2025 11:13:19 +0000
Message-ID: <381570.c2662793795@nixpkgs.nixlore.dev>
In-Reply-To: <381570@nixpkgs.nixlore.dev>
References: <381570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381570#issuecomment-2662793795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381570-to-release-24.11 origin/release-24.11
cd .worktree/backport-381570-to-release-24.11
git switch --create backport-381570-to-release-24.11
git cherry-pick -x 2018658a6a32cff74b5bd52a5501e1f9343eac94
```
