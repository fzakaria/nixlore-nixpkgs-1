From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 9.1 -> 9.2
Date: Mon, 13 Jan 2025 09:29:04 +0000
Message-ID: <373072.c2586597509@nixpkgs.nixlore.dev>
In-Reply-To: <373072@nixpkgs.nixlore.dev>
References: <373072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373072#issuecomment-2586597509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373072-to-release-24.11 origin/release-24.11
cd .worktree/backport-373072-to-release-24.11
git switch --create backport-373072-to-release-24.11
git cherry-pick -x c07ae1a2e775656974c69a8c857d3b1d27f8ece0
```
