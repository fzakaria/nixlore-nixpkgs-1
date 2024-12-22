From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.2 -> 0.7.3
Date: Sun, 22 Dec 2024 20:59:07 +0000
Message-ID: <358785.c2558597413@nixpkgs.nixlore.dev>
In-Reply-To: <358785@nixpkgs.nixlore.dev>
References: <358785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358785#issuecomment-2558597413
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-358785-to-release-24.05 origin/release-24.05
cd .worktree/backport-358785-to-release-24.05
git switch --create backport-358785-to-release-24.05
git cherry-pick -x 576701eebceed7402943fa82e02bbce136d2d61a 705ae9b92e70c3abd0668c58ecee298127db188c
```
