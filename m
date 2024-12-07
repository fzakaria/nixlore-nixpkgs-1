From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] timeshift: format expressions and sort dependencies alphabetically
Date: Sat, 07 Dec 2024 16:21:33 +0000
Message-ID: <362860.c2525233734@nixpkgs.nixlore.dev>
In-Reply-To: <362860@nixpkgs.nixlore.dev>
References: <362860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362860#issuecomment-2525233734
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changed files are identical to those on the `master` branch. This backporting PR should be safe to merge if Timeshift builds and runs.

```
nixpkgs_losslesscut on  HEAD (77b46b8) [$] took 14s 
❯ git diff origin/master:pkgs/applications/backup/timeshift origin/backport-362740-to-release-24.11:pkgs/applications/backup/timeshift/

nixpkgs_losslesscut on  HEAD (77b46b8) [$] 
❯ 
```
