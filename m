From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oelint-adv: 3.26.6 -> 3.26.12
Date: Thu, 11 Jan 2024 13:09:48 +0000
Message-ID: <279470.c1887133516@nixpkgs.nixlore.dev>
In-Reply-To: <279470@nixpkgs.nixlore.dev>
References: <279470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279470#issuecomment-1887133516
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279470-to-release-23.11 origin/release-23.11
cd .worktree/backport-279470-to-release-23.11
git switch --create backport-279470-to-release-23.11
git cherry-pick -x 1dbdb3bf87285957b16919970552ef015d0bf0eb
```
