From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.maxminddb: 1.12.0 -> 1.12.1
Date: Tue, 06 May 2025 04:59:19 +0000
Message-ID: <404551.c2853282107@nixpkgs.nixlore.dev>
In-Reply-To: <404551@nixpkgs.nixlore.dev>
References: <404551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404551#issuecomment-2853282107
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404551-to-release-24.11 origin/release-24.11
cd .worktree/backport-404551-to-release-24.11
git switch --create backport-404551-to-release-24.11
git cherry-pick -x 49e7a7e9d05ab0d9db317a17620575d316a8e727
```
