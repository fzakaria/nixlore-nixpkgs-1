From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.4 -> 4.20.8
Date: Thu, 05 Jun 2025 06:52:34 +0000
Message-ID: <414048.c2942977452@nixpkgs.nixlore.dev>
In-Reply-To: <414048@nixpkgs.nixlore.dev>
References: <414048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414048#issuecomment-2942977452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414048-to-release-24.11 origin/release-24.11
cd .worktree/backport-414048-to-release-24.11
git switch --create backport-414048-to-release-24.11
git cherry-pick -x b05348651da80907d55802507b45e0e542b8b992
```
