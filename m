From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksynergy: drop
Date: Thu, 19 Jun 2025 23:39:02 +0000
Message-ID: <418001.c2989394296@nixpkgs.nixlore.dev>
In-Reply-To: <418001@nixpkgs.nixlore.dev>
References: <418001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418001#issuecomment-2989394296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418001-to-release-25.05 origin/release-25.05
cd .worktree/backport-418001-to-release-25.05
git switch --create backport-418001-to-release-25.05
git cherry-pick -x 67c9f3c86409d44070fecc7b5ffa4fcd10f591e4
```
