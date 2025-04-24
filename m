From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavebox: 10.135.15-2 -> 10.135.21-2
Date: Thu, 24 Apr 2025 20:52:18 +0000
Message-ID: <401353.c2828832519@nixpkgs.nixlore.dev>
In-Reply-To: <401353@nixpkgs.nixlore.dev>
References: <401353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401353#issuecomment-2828832519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401353-to-release-24.11 origin/release-24.11
cd .worktree/backport-401353-to-release-24.11
git switch --create backport-401353-to-release-24.11
git cherry-pick -x 1f479ee37bdda474ba986da3118c13f814850da8
```
