From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-timer: 1.6.2 -> 2.0.3
Date: Sat, 11 Jan 2025 17:57:46 +0000
Message-ID: <372567.c2585357941@nixpkgs.nixlore.dev>
In-Reply-To: <372567@nixpkgs.nixlore.dev>
References: <372567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372567#issuecomment-2585357941
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372567-to-release-24.11 origin/release-24.11
cd .worktree/backport-372567-to-release-24.11
git switch --create backport-372567-to-release-24.11
git cherry-pick -x b636d2825d35710e184d47687a24214f9383eb73
```
