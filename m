From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.12.6 -> 4.12.7
Date: Thu, 13 Mar 2025 11:26:32 +0000
Message-ID: <389400.c2720920711@nixpkgs.nixlore.dev>
In-Reply-To: <389400@nixpkgs.nixlore.dev>
References: <389400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389400#issuecomment-2720920711
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389400-to-release-24.11 origin/release-24.11
cd .worktree/backport-389400-to-release-24.11
git switch --create backport-389400-to-release-24.11
git cherry-pick -x d82862cd8ffcbc6f225950566de021cc8d02c222
```
