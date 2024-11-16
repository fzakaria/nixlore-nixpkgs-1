From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.7.2 -> 5.7.4
Date: Sat, 16 Nov 2024 11:20:01 +0000
Message-ID: <351402.c2480527836@nixpkgs.nixlore.dev>
In-Reply-To: <351402@nixpkgs.nixlore.dev>
References: <351402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351402#issuecomment-2480527836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351402-to-release-24.05 origin/release-24.05
cd .worktree/backport-351402-to-release-24.05
git switch --create backport-351402-to-release-24.05
git cherry-pick -x 61fd228ac959cd231b3aa768e26d15f6c3a01ac4
```
