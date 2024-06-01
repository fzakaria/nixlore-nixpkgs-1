From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add aarch64-linux support
Date: Sat, 01 Jun 2024 19:46:22 +0000
Message-ID: <316345.c2143563512@nixpkgs.nixlore.dev>
In-Reply-To: <316345@nixpkgs.nixlore.dev>
References: <316345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316345#issuecomment-2143563512
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting involves cherry picking commits from master branch (obviously PRs need to be merged first) into one of supported release branches. Current release is 24.05, so one should clone `release-24.05` branch and make a PR to that branch with the cherry picked changes. 

Guide is [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes).

In this particular case, commit from this PR and https://github.com/NixOS/nixpkgs/pull/278514 are to be cherry-picked. 

Automatic backport (can only be done by a maintainer) failed because the earlier change has not been backported yet.
