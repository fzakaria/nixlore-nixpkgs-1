From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher: 3.0.18 -> 3.0.19
Date: Mon, 02 Jun 2025 21:42:40 +0000
Message-ID: <413296.c2932614629@nixpkgs.nixlore.dev>
In-Reply-To: <413296@nixpkgs.nixlore.dev>
References: <413296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413296#issuecomment-2932614629
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413296-to-release-25.05 origin/release-25.05
cd .worktree/backport-413296-to-release-25.05
git switch --create backport-413296-to-release-25.05
git cherry-pick -x 6041ea02f4280e63753c792da9ff533b7ce2193e
```
