From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.django_5: 5.1 -> 5.2
Date: Sun, 10 Aug 2025 09:32:02 +0000
Message-ID: <416022.c3172501331@nixpkgs.nixlore.dev>
In-Reply-To: <416022@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022#issuecomment-3172501331
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416022-to-release-25.05 origin/release-25.05
cd .worktree/backport-416022-to-release-25.05
git switch --create backport-416022-to-release-25.05
git cherry-pick -x 2fa44a6777ae30971f6f842882012d912df944d0 5d0bac880feb851703fc5460b0615e31f8a35c80 127252b5ed85c83416c6de760d97b00dd14cab8e 611b1e21e19b1c3fd452cb96c0491299b4ca4f0c f6f5cf8b93bf3da3baa4b017a44951b18ae55330 63acd590946323a19905a3ad428b49ac2d44b04b 58996511f655c52d5f6c3cb990ce32b55dfd9922 e1077a7e298425ff743d5b6d6e2af7a30386bc7b dcf15c53377212aea4151a02ade6266a633e48df 0d5b5c6213e27a50ce735bc12db29ef351148cc1 2f3a937a2e41e11dd91a29eaf18e2e9529b7dcde
```
