From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impression: use fetchCargoVendor
Date: Mon, 27 Jan 2025 05:35:11 +0000
Message-ID: <377203.c2614883531@nixpkgs.nixlore.dev>
In-Reply-To: <377203@nixpkgs.nixlore.dev>
References: <377203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377203#issuecomment-2614883531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377203-to-release-24.11 origin/release-24.11
cd .worktree/backport-377203-to-release-24.11
git switch --create backport-377203-to-release-24.11
git cherry-pick -x 13069f6a43f2ee5c74e40cf6a90548a38d6946a9
```
