From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 140.0b4 -> 140.0b9
Date: Sat, 14 Jun 2025 16:47:04 +0000
Message-ID: <416696.c2972867548@nixpkgs.nixlore.dev>
In-Reply-To: <416696@nixpkgs.nixlore.dev>
References: <416696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416696#issuecomment-2972867548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416696-to-release-24.11 origin/release-24.11
cd .worktree/backport-416696-to-release-24.11
git switch --create backport-416696-to-release-24.11
git cherry-pick -x 97845ee289be2a3f3b19815aafc00ed1e9d185b3
```
