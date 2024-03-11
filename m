From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux 6.8
Date: Mon, 11 Mar 2024 14:54:05 +0000
Message-ID: <294916.c1988633897@nixpkgs.nixlore.dev>
In-Reply-To: <294916@nixpkgs.nixlore.dev>
References: <294916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294916#issuecomment-1988633897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294916-to-release-23.11 origin/release-23.11
cd .worktree/backport-294916-to-release-23.11
git switch --create backport-294916-to-release-23.11
git cherry-pick -x dd01167b677deb245fcc4089d5b0e375bfb97dab a512cf4642b1ce97a7c19eb4d02339c1811caa94
```
