From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tomcat9: 9.0.90 -> 9.0.91, tomcat10: 10.1.25 -> 10.1.26
Date: Fri, 19 Jul 2024 15:20:46 +0000
Message-ID: <327105.c2239445712@nixpkgs.nixlore.dev>
In-Reply-To: <327105@nixpkgs.nixlore.dev>
References: <327105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327105#issuecomment-2239445712
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327105-to-release-24.05 origin/release-24.05
cd .worktree/backport-327105-to-release-24.05
git switch --create backport-327105-to-release-24.05
git cherry-pick -x ddc35970180d2ecfb6e214da458461c9af5363c7 eda65c2b4348500d33917c48e11622aba3e5b4ff 8c1f535d375efa70a6957b94e9a69fc1911fccfa 4796b6afabeb2ea993bae1472970f30859c2461c
```
