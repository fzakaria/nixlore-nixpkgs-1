From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/signald, signald, signaldctl, purple-signald: drop
Date: Sun, 18 May 2025 18:23:28 +0000
Message-ID: <407959.c2889139640@nixpkgs.nixlore.dev>
In-Reply-To: <407959@nixpkgs.nixlore.dev>
References: <407959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407959#issuecomment-2889139640
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407959-to-release-25.05 origin/release-25.05
cd .worktree/backport-407959-to-release-25.05
git switch --create backport-407959-to-release-25.05
git cherry-pick -x 9958792cae52b1b607157697bedc0f4ddbf42b12 1cfcd51cf1414545089c034e7d24a49650c1be4e 0f842e0540cd17e9a9e980dadbded478d6482e7c 2b19df574ccb34b5a3e72f375e80487b4bad6072 3186b66d0aa2cf2bd162fb6e3685c216f7d56d4f
```
