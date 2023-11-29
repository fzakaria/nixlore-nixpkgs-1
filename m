From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin, jellyfin-web: 10.8.12 -> 10.8.13
Date: Wed, 29 Nov 2023 18:23:25 +0000
Message-ID: <270945.c1832471071@nixpkgs.nixlore.dev>
In-Reply-To: <270945@nixpkgs.nixlore.dev>
References: <270945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270945#issuecomment-1832471071
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-270945-to-release-23.05 origin/release-23.05
cd .worktree/backport-270945-to-release-23.05
git switch --create backport-270945-to-release-23.05
git cherry-pick -x 2d4a8ed6c4636a272997a0b9258cc9d53e931036 d60046d367b0a99b2372750e53f1bd6881e33bf7
```
