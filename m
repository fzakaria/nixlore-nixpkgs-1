From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Mon, 27 Nov 2023 04:11:14 +0000
Message-ID: <264661.c1827097208@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1827097208
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264661-to-release-23.05 origin/release-23.05
cd .worktree/backport-264661-to-release-23.05
git switch --create backport-264661-to-release-23.05
git cherry-pick -x 7a363cef5fde13b484019ef342dbdd91c30b3200
```
