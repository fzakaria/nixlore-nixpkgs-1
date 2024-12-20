From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-unstable: 1.15.3+20241112git6e850cb52 -> 1.15.3+20241217git398e80b6e
Date: Fri, 20 Dec 2024 11:15:09 +0000
Message-ID: <366706.c2556797252@nixpkgs.nixlore.dev>
In-Reply-To: <366706@nixpkgs.nixlore.dev>
References: <366706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366706#issuecomment-2556797252
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366706-to-release-24.11 origin/release-24.11
cd .worktree/backport-366706-to-release-24.11
git switch --create backport-366706-to-release-24.11
git cherry-pick -x 1f6b08c2f4e72e02951e3c7f6bd67b83c404374c
```
