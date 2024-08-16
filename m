From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Fri, 16 Aug 2024 10:59:42 +0000
Message-ID: <332183.c2293295771@nixpkgs.nixlore.dev>
In-Reply-To: <332183@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#issuecomment-2293295771
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332183-to-release-24.05 origin/release-24.05
cd .worktree/backport-332183-to-release-24.05
git switch --create backport-332183-to-release-24.05
git cherry-pick -x 81c0783c0e71d429c86f40476f7c1b91bd990bcd
```
