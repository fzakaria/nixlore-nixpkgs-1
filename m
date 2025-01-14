From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerrit: 3.11.0 -> 3.11.1
Date: Tue, 14 Jan 2025 09:30:57 +0000
Message-ID: <373639.c2589426936@nixpkgs.nixlore.dev>
In-Reply-To: <373639@nixpkgs.nixlore.dev>
References: <373639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373639#issuecomment-2589426936
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373639-to-release-24.11 origin/release-24.11
cd .worktree/backport-373639-to-release-24.11
git switch --create backport-373639-to-release-24.11
git cherry-pick -x 429b850ef4923b61f8964da93c30138e232ba9eb 174397b317855ae0885d39f323196789c0db8619
```
