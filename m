From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 07 Dec 2023 08:41:40 +0000
Message-ID: <264331.c1844904627@nixpkgs.nixlore.dev>
In-Reply-To: <264331@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#issuecomment-1844904627
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-264331-to-release-23.11 origin/release-23.11
cd .worktree/backport-264331-to-release-23.11
git switch --create backport-264331-to-release-23.11
git cherry-pick -x df46b418951994499f8b6c4cc12db65f807ea50f 092aaf841806e8a5fcdfea566bbaae2e25cea069 ad277ea47e17e3073ba61af07284d1dff8d1601e
```
