From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-galera: 26.4.21 -> 26.4.22
Date: Wed, 05 Mar 2025 16:54:54 +0000
Message-ID: <386479.c2701526963@nixpkgs.nixlore.dev>
In-Reply-To: <386479@nixpkgs.nixlore.dev>
References: <386479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386479#issuecomment-2701526963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386479-to-release-24.11 origin/release-24.11
cd .worktree/backport-386479-to-release-24.11
git switch --create backport-386479-to-release-24.11
git cherry-pick -x 242c170b76180c5290c7257392fbac298f5ca9b4
```
