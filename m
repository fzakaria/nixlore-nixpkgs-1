From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-codesniffer: 3.12.0 -> 3.12.2
Date: Sun, 13 Apr 2025 09:29:01 +0000
Message-ID: <398308.c2799878063@nixpkgs.nixlore.dev>
In-Reply-To: <398308@nixpkgs.nixlore.dev>
References: <398308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398308#issuecomment-2799878063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398308-to-release-24.11 origin/release-24.11
cd .worktree/backport-398308-to-release-24.11
git switch --create backport-398308-to-release-24.11
git cherry-pick -x c86bc1d321461136d560cc42040927132c1e6edf
```
