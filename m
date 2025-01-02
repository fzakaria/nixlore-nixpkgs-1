From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGraalvm: fix build on x86_64-darwin
Date: Thu, 02 Jan 2025 21:27:49 +0000
Message-ID: <360254.c2568402048@nixpkgs.nixlore.dev>
In-Reply-To: <360254@nixpkgs.nixlore.dev>
References: <360254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360254#issuecomment-2568402048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360254-to-release-24.11 origin/release-24.11
cd .worktree/backport-360254-to-release-24.11
git switch --create backport-360254-to-release-24.11
git cherry-pick -x 83b526817ad2a8a834a46e290110617fe3391bf0 551230b7a99d557f45a76158c4abbcc307db7ad5
```
