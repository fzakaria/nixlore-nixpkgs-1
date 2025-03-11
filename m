From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: 136.0 -> 136.0.1
Date: Tue, 11 Mar 2025 12:01:58 +0000
Message-ID: <388936.c2713914188@nixpkgs.nixlore.dev>
In-Reply-To: <388936@nixpkgs.nixlore.dev>
References: <388936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388936#issuecomment-2713914188
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388936-to-release-24.11 origin/release-24.11
cd .worktree/backport-388936-to-release-24.11
git switch --create backport-388936-to-release-24.11
git cherry-pick -x b44ddf2652ad82139d23e7407eb2d9b9dbfdd2b1 e4a4767e5bb08f158ee7c90fb35ffdd3eb583803
```
