From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.11.0esr -> 128.11.1esr
Date: Fri, 20 Jun 2025 05:16:36 +0000
Message-ID: <418315.c2989823089@nixpkgs.nixlore.dev>
In-Reply-To: <418315@nixpkgs.nixlore.dev>
References: <418315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418315#issuecomment-2989823089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-418315-to-release-24.11 origin/release-24.11
cd .worktree/backport-418315-to-release-24.11
git switch --create backport-418315-to-release-24.11
git cherry-pick -x 1daafc52a341082b4daa7b452afa7e36c8cc7074
```
