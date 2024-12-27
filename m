From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] LInux Hardened Kernel Updates for 2024-12-25
Date: Fri, 27 Dec 2024 01:26:28 +0000
Message-ID: <368235.c2563216195@nixpkgs.nixlore.dev>
In-Reply-To: <368235@nixpkgs.nixlore.dev>
References: <368235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368235#issuecomment-2563216195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-368235-to-release-24.05 origin/release-24.05
cd .worktree/backport-368235-to-release-24.05
git switch --create backport-368235-to-release-24.05
git cherry-pick -x 743b310b329063653805cf2191f27bb2feb792c8 f04d7668946332612eb7e4b5d4427f878de10242 e3d798d1017addd6c006bf811886660229dce812 11aa7fa5b571c3ee39419294c805a42a521af872 438b90863b44f22d55155af5b92064bc4a5532f9 525f140471cbe6cafe3a481288ee58987ab50c6e 32f71416563fd8c8d1bcce4a7085c5007a682ef2
```
