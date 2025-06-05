From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.4.3684.43 -> 7.4.3684.46
Date: Thu, 05 Jun 2025 21:24:10 +0000
Message-ID: <414126.c2946332734@nixpkgs.nixlore.dev>
In-Reply-To: <414126@nixpkgs.nixlore.dev>
References: <414126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414126#issuecomment-2946332734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414126-to-release-25.05 origin/release-25.05
cd .worktree/backport-414126-to-release-25.05
git switch --create backport-414126-to-release-25.05
git cherry-pick -x f633b66c34008394626e708cf0fc820b4905646a
```
