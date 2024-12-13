From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.10.6 -> 0.10.7
Date: Fri, 13 Dec 2024 22:10:52 +0000
Message-ID: <365005.c2542463565@nixpkgs.nixlore.dev>
In-Reply-To: <365005@nixpkgs.nixlore.dev>
References: <365005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365005#issuecomment-2542463565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-365005-to-release-24.05 origin/release-24.05
cd .worktree/backport-365005-to-release-24.05
git switch --create backport-365005-to-release-24.05
git cherry-pick -x f146be0b62e8ec1e359fbde539eab022f08b515b
```
