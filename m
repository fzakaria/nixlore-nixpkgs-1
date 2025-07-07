From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librecast: clean up & add updateScript and NGI team
Date: Mon, 07 Jul 2025 09:12:58 +0000
Message-ID: <423145.c3044112847@nixpkgs.nixlore.dev>
In-Reply-To: <423145@nixpkgs.nixlore.dev>
References: <423145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423145#issuecomment-3044112847
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423145-to-release-25.05 origin/release-25.05
cd .worktree/backport-423145-to-release-25.05
git switch --create backport-423145-to-release-25.05
git cherry-pick -x 7d055849e2a87c796be73cea2949e5cb0be83068 ab6afb77ba198cf90543ed6b0f65c93a2d6c362e 829db1ebd752d9f59ed4b5bff4c7e00d469c58b2 aef40445c1bc9fc4a4121879f7c70ce55782eb27
```
