From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: fix tests on sandboxed Darwin
Date: Tue, 24 Jun 2025 08:50:23 +0000
Message-ID: <418797.c2999407694@nixpkgs.nixlore.dev>
In-Reply-To: <418797@nixpkgs.nixlore.dev>
References: <418797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418797#issuecomment-2999407694
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-418797-to-release-24.11 origin/release-24.11
cd .worktree/backport-418797-to-release-24.11
git switch --create backport-418797-to-release-24.11
git cherry-pick -x 5e3aab16040afe6fed8d31aa9d08441992126889
```
