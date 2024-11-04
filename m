From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: allow merging extraConfig and extraImports
Date: Mon, 04 Nov 2024 12:32:30 +0000
Message-ID: <322469.c2454598187@nixpkgs.nixlore.dev>
In-Reply-To: <322469@nixpkgs.nixlore.dev>
References: <322469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322469#issuecomment-2454598187
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322469-to-release-24.05 origin/release-24.05
cd .worktree/backport-322469-to-release-24.05
git switch --create backport-322469-to-release-24.05
git cherry-pick -x f579c189a761139aacb2ca34d8a2d655046a0cfd
```
