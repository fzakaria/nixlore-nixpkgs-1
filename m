From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.8.0esr -> 128.8.1esr
Date: Fri, 28 Mar 2025 09:54:09 +0000
Message-ID: <393836.c2760768808@nixpkgs.nixlore.dev>
In-Reply-To: <393836@nixpkgs.nixlore.dev>
References: <393836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393836#issuecomment-2760768808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393836-to-release-24.11 origin/release-24.11
cd .worktree/backport-393836-to-release-24.11
git switch --create backport-393836-to-release-24.11
git cherry-pick -x 6b75ac0dd175cb8e2299588139756088be89cc0a
```
