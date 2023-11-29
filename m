From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.95.1 -> 1.97.0
Date: Wed, 29 Nov 2023 15:58:26 +0000
Message-ID: <270701.c1832191287@nixpkgs.nixlore.dev>
In-Reply-To: <270701@nixpkgs.nixlore.dev>
References: <270701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270701#issuecomment-1832191287
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-270701-to-release-23.05 origin/release-23.05
cd .worktree/backport-270701-to-release-23.05
git switch --create backport-270701-to-release-23.05
git cherry-pick -x 2594adc657efacbae83c40277f2a9884cf8b3647 fd522b612dd1c56daa06f44a3c216ae7a2c2d9fb
```
