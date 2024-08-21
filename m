From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Wed, 21 Aug 2024 08:19:18 +0000
Message-ID: <317972.c2301445725@nixpkgs.nixlore.dev>
In-Reply-To: <317972@nixpkgs.nixlore.dev>
References: <317972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317972#issuecomment-2301445725
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-317972-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-317972-to-staging-24.05
git switch --create backport-317972-to-staging-24.05
git cherry-pick -x db32fe79bd067d562700241a03e3125552a5fd29
```
