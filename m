From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-43 -> 7.1.1-44
Date: Mon, 24 Feb 2025 04:19:00 +0000
Message-ID: <384480.c2677403950@nixpkgs.nixlore.dev>
In-Reply-To: <384480@nixpkgs.nixlore.dev>
References: <384480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384480#issuecomment-2677403950
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384480-to-release-24.11 origin/release-24.11
cd .worktree/backport-384480-to-release-24.11
git switch --create backport-384480-to-release-24.11
git cherry-pick -x 079b4ca31dd8f8523c38668bd8dc61f1f8b29fbe
```
