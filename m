From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.13.0 -> 0.13.1
Date: Tue, 20 Feb 2024 08:50:49 +0000
Message-ID: <279625.c1953737488@nixpkgs.nixlore.dev>
In-Reply-To: <279625@nixpkgs.nixlore.dev>
References: <279625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279625#issuecomment-1953737488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279625-to-release-23.11 origin/release-23.11
cd .worktree/backport-279625-to-release-23.11
git switch --create backport-279625-to-release-23.11
git cherry-pick -x e388a05601ccaeb6fbbf059e3cc0eafcf8a5fd64
```
