From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Tue, 18 Feb 2025 14:27:33 +0000
Message-ID: <382604.c2665875307@nixpkgs.nixlore.dev>
In-Reply-To: <382604@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#issuecomment-2665875307
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382604-to-release-24.11 origin/release-24.11
cd .worktree/backport-382604-to-release-24.11
git switch --create backport-382604-to-release-24.11
git cherry-pick -x 7e80079af151c82cb0a0d5c092439b84edb05f7e 1feaad04030d5dcd4ccad5376a95faf7ac4f87b9
```
