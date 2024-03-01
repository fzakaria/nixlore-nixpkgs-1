From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-03-01
Date: Fri, 01 Mar 2024 15:50:47 +0000
Message-ID: <292573.c1973428665@nixpkgs.nixlore.dev>
In-Reply-To: <292573@nixpkgs.nixlore.dev>
References: <292573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292573#issuecomment-1973428665
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292573-to-release-23.11 origin/release-23.11
cd .worktree/backport-292573-to-release-23.11
git switch --create backport-292573-to-release-23.11
git cherry-pick -x a190a93d59548fcf8ffa66bb6f6a9a9ea572cd46 e5adec46da5803ba373beb931923b591099df7c2 dc81b2ea9ec340b6147fad82b35c7a3b742cb75c 3a05b894f646905ac4932db2befd02daa29bab2e 26856a40a8c120246d64ac5b93471c142a355efe 01a3cfdf71e3565e78478fc9451850d8230affa3 72f4920f2f4e250c6fcc4d946467995f47f45d46 39f3ac14a4ac25ddb6a3778bea9b9b903ea0e097 c60dafe6b735c3da2cbc6c438330d5d5ab0a9d0f
```
