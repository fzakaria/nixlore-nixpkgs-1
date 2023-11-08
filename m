From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 7.2 -> 8.0
Date: Wed, 08 Nov 2023 08:16:16 +0000
Message-ID: <266131.c1801293111@nixpkgs.nixlore.dev>
In-Reply-To: <266131@nixpkgs.nixlore.dev>
References: <266131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266131#issuecomment-1801293111
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-266131-to-release-23.05 origin/release-23.05
cd .worktree/backport-266131-to-release-23.05
git checkout -b backport-266131-to-release-23.05
ancref=$(git merge-base 2962158b12ccfaec9fc37562f66a1c7f95e1c82e 8cda15836d00638ce735913f68f290fcbaada5b6)
git cherry-pick -x $ancref..8cda15836d00638ce735913f68f290fcbaada5b6
```
