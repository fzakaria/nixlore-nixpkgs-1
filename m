From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_17: init at 17.2.1; teleport: Use fetchCargoVendor
Date: Wed, 12 Feb 2025 08:49:20 +0000
Message-ID: <380613.c2653022826@nixpkgs.nixlore.dev>
In-Reply-To: <380613@nixpkgs.nixlore.dev>
References: <380613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380613#issuecomment-2653022826
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380613-to-release-24.11 origin/release-24.11
cd .worktree/backport-380613-to-release-24.11
git switch --create backport-380613-to-release-24.11
git cherry-pick -x ce9995c88d940119e6685c97ac90f7d72996809f 86f814fc41eb5ab804b6f2414a84c642e5cb901a
```
