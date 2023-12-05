From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Tue, 05 Dec 2023 19:40:46 +0000
Message-ID: <272063.c1841501978@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#issuecomment-1841501978
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-272063-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-272063-to-staging-23.11
git switch --create backport-272063-to-staging-23.11
git cherry-pick -x 5bda2ec626a4107f8adc3a7e58c16c0594c40d2c 3ee37e4356ef08d0a4b872e76031983288e40a80 e5b174bedb0af5f8da2be151f241b6d0174f6bfb 238138417344ba277e80ed451ce5f80f47dd86f2 5c2a368f87f0f3b0585255aaa5a2d1547da4c29c 361d7da37f7bb945a026cb15dcb5ec548bf87e95 6c63202052bb23151ca77b613357c790c5542e42 0dc161b2f806aa3d9dd7bee4f3dbb5289bc98eeb ee108108fcbe21999ecc1f36ac730c15376dc824 58819d631edc8ffa5658ef025e1b1c04903cc43f 31f1b517cdea429dc7a6c212ca650ea184c75a93 0c4b1fcfba531c8f33b416583053df2582a6843e 9cc210a7839f4e2aeb13bcadc96981daf8bc6501 3e37f3c9836da7cf6dd2c3d66a442cd8c74113b3 0f047c2372f2ebfaf67fad4aaacc131f5d879583 4c6d2b81cf4dd94398a6fc5b3727c685b439f4b3 9d729f260d023569a20c4339776e6b442a9f588c a7891f2adaf409a95b2c0d8e373270993951e69d 182e6b41d08d37c8eb817212b88b37b671abfb22 e084a6c648fecd473ff6190a5acac3369b292530 d031523a012688079e3bef68abaab2f8c5d099af 37ec2cb6b173c7d5b78ec704db533454f9bc84ba b9635cfa4d659ca652ab4c400988d6c8b1e453c0 18a2e518cdcef0764cfd7a96c39fdc0e7874e9fd
```
