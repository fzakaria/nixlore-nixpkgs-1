From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: add nuget.org as a package source when there is no <clear/>
Date: Tue, 08 Apr 2025 15:01:12 +0000
Message-ID: <367544.c2786749777@nixpkgs.nixlore.dev>
In-Reply-To: <367544@nixpkgs.nixlore.dev>
References: <367544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367544#issuecomment-2786749777
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367544-to-release-24.11 origin/release-24.11
cd .worktree/backport-367544-to-release-24.11
git switch --create backport-367544-to-release-24.11
git cherry-pick -x 86b2ae1989c719a750bcf58c40a8bd04b1dfe815
```
