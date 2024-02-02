From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tzdata: 2023d -> 2024a
Date: Fri, 02 Feb 2024 23:29:42 +0000
Message-ID: <285623.c1924902084@nixpkgs.nixlore.dev>
In-Reply-To: <285623@nixpkgs.nixlore.dev>
References: <285623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285623#issuecomment-1924902084
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-285623-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-285623-to-staging-23.11
git switch --create backport-285623-to-staging-23.11
git cherry-pick -x e81e82cdccfc40966f4905aafb5f2d19cdc0f4c0 17a860e8dc94d0a455d7d819f3f912c17d681c6a 6c8f89faa9d1dbcae853a218c783fbe06d447507
```
