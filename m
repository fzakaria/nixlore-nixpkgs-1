From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: allow setting security.acme.defaults.server = null to keep old accounts directory
Date: Tue, 04 Jun 2024 19:58:50 +0000
Message-ID: <317257.c2148318018@nixpkgs.nixlore.dev>
In-Reply-To: <317257@nixpkgs.nixlore.dev>
References: <317257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317257#issuecomment-2148318018
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317257-to-release-24.05 origin/release-24.05
cd .worktree/backport-317257-to-release-24.05
git switch --create backport-317257-to-release-24.05
git cherry-pick -x d1f07e63820121bde6b939be7cfafbef2ea9939d f8439331dc74c7f4d1603c510352a07b2771b273
```
