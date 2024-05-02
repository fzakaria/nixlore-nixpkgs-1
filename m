From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Thu, 02 May 2024 09:17:01 +0000
Message-ID: <280940.c2089985662@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-2089985662
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280940-to-release-23.11 origin/release-23.11
cd .worktree/backport-280940-to-release-23.11
git switch --create backport-280940-to-release-23.11
git cherry-pick -x 928146bc296cbda5615de5fb1d581299d10d1aa0 21ed8adb5e6eb46008a331884d856dd077aa7997 471a8ed428b1734b2ca95358285e8803438d2d76 1f670eeed324218d7a9e6431aa9bfc244f27ff13 e82299570ee4385cb711267b3daa164116081646 896919ded57b9c8fbccc88f2e69cf44a8fe3e356
```
