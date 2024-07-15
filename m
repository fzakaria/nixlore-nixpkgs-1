From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linode-cli: 5.45.0 -> 5.50.0
Date: Mon, 15 Jul 2024 21:16:45 +0000
Message-ID: <327408.c2229457092@nixpkgs.nixlore.dev>
In-Reply-To: <327408@nixpkgs.nixlore.dev>
References: <327408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327408#issuecomment-2229457092
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327408-to-release-24.05 origin/release-24.05
cd .worktree/backport-327408-to-release-24.05
git switch --create backport-327408-to-release-24.05
git cherry-pick -x 592cb1ee5d89c8f8c1a35b61a3e27d3d32edebad 66572bc17554c1810045c9b05418225c3b89b456 c0af897d90aa1fff4b953fc284bd73a3040bdfe1 694f2edcbf0310cd662e4a36f3fe8f3541be358f f7c05d862df52325b24917531e3edd0481ed961a 050f873c0eea4a5ceb91710f5bf8b13f77491009
```
