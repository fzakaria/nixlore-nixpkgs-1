From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzsz: fix clang -Werror on darwin
Date: Sun, 03 Dec 2023 17:03:34 +0000
Message-ID: <268833.c1837539807@nixpkgs.nixlore.dev>
In-Reply-To: <268833@nixpkgs.nixlore.dev>
References: <268833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268833#issuecomment-1837539807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-268833-to-release-23.11 origin/release-23.11
cd .worktree/backport-268833-to-release-23.11
git switch --create backport-268833-to-release-23.11
git cherry-pick -x a91d4613a64c84819c0f533383adf4a938958d52
```
