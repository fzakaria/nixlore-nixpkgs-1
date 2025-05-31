From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: *actually* fix CVE-2025-48060
Date: Sat, 31 May 2025 08:14:17 +0000
Message-ID: <412590.c2924657319@nixpkgs.nixlore.dev>
In-Reply-To: <412590@nixpkgs.nixlore.dev>
References: <412590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412590#issuecomment-2924657319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-412590-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-412590-to-staging-25.05
git switch --create backport-412590-to-staging-25.05
git cherry-pick -x c9c1e1abb28153e0009db2497e1a7365d9e6707e
```
