From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/archisteamfarm: fix crash when web-ui is disabled
Date: Thu, 23 May 2024 11:13:21 +0000
Message-ID: <313228.c2126848574@nixpkgs.nixlore.dev>
In-Reply-To: <313228@nixpkgs.nixlore.dev>
References: <313228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313228#issuecomment-2126848574
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313228-to-release-23.11 origin/release-23.11
cd .worktree/backport-313228-to-release-23.11
git switch --create backport-313228-to-release-23.11
git cherry-pick -x 02e9c36e59ecdc0ac45be4b4976bb3497135c796
```
