From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix CVE-2025-5278
Date: Fri, 30 May 2025 16:47:42 +0000
Message-ID: <412276.c2922876824@nixpkgs.nixlore.dev>
In-Reply-To: <412276@nixpkgs.nixlore.dev>
References: <412276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412276#issuecomment-2922876824
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-412276-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-412276-to-staging-24.11
git switch --create backport-412276-to-staging-24.11
git cherry-pick -x 79b4d7669a1ab4465ae96ee37835c85b86098f0b 59918e44cf78cd7a64a6dd7242d23e5d79650896
```
