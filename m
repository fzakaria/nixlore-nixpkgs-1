From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Mon, 10 Feb 2025 11:56:43 +0000
Message-ID: <358638.c2647774577@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2647774577
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358638-to-release-24.11 origin/release-24.11
cd .worktree/backport-358638-to-release-24.11
git switch --create backport-358638-to-release-24.11
git cherry-pick -x a09e851dc4f6327d847c8a6a2f34e82317b534d6
```
