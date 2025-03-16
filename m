From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixVersions.nix_2_26: Update and improve packaging
Date: Sun, 16 Mar 2025 19:53:47 +0000
Message-ID: <383508.c2727619440@nixpkgs.nixlore.dev>
In-Reply-To: <383508@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508#issuecomment-2727619440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383508-to-release-24.11 origin/release-24.11
cd .worktree/backport-383508-to-release-24.11
git switch --create backport-383508-to-release-24.11
git cherry-pick -x ab7ba5b36bf65249f69a848f2c9039dd4b1880a5 7402e825371fb1100fc6d18e2d1b6247bcb1fcfd 0812c9a321003c924868051d2b2e1934e8880f3f 2850cb73660db33ec3774fac4332b84a794cd3c8 965a81e391c91b6b242828752ed66bb4f99a2d0d 677054fccb27b4ce1462395e805db76d03a71137 54c0d44805ee9f84a1cfb412fa43cd97f4c7928e 375ef884db98a8147896f2e623155b5dd8a72422 56515d0f7783cd0dbd5e4a4919bd925da4a7cbf5 7be664a75c5ba2f03102965afa3890081456cd51 e4d9c996fb3b7598cbc302ee3c8517a0c315b7ec 8f38b56e2000e18717fb69101c2c9c3c61fea0ec 2be4c2c054af250afdcf1edc415ff5a593473695
```
