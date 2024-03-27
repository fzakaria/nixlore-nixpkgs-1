From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.14.18 -> 0.14.20
Date: Wed, 27 Mar 2024 14:43:07 +0000
Message-ID: <299296.c2022951490@nixpkgs.nixlore.dev>
In-Reply-To: <299296@nixpkgs.nixlore.dev>
References: <299296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299296#issuecomment-2022951490
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299296-to-release-23.11 origin/release-23.11
cd .worktree/backport-299296-to-release-23.11
git switch --create backport-299296-to-release-23.11
git cherry-pick -x 0ddbb4352be1773015b0f009cf52a3bc27f02b84
```
