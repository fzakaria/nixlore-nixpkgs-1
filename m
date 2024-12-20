From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Fri, 20 Dec 2024 12:32:51 +0000
Message-ID: <348253.c2556919778@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#issuecomment-2556919778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-348253-to-release-24.11 origin/release-24.11
cd .worktree/backport-348253-to-release-24.11
git switch --create backport-348253-to-release-24.11
git cherry-pick -x 2928dcaf2918fea68fd5b1fd4fae5b06738cedf5 989f87745ba2ba6225ca200a1820756cd4b96656 d4b61ee6e351ef4ae2eaa5584f12c9890bd0f885 b31ee5c7e268c71b559df70f5ea3455c0c4deaef 5a072ae0ed1f073226cec73ce2bd61e3ddb838f3 368ac90b38e442bcfa49eb7bdc98a7183b182dc2
```
