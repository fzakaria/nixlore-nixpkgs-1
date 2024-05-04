From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] invidious: 0.20.1-unstable-2024-04-10 -> 2.20240427
Date: Sat, 04 May 2024 07:44:20 +0000
Message-ID: <307083.c2094066884@nixpkgs.nixlore.dev>
In-Reply-To: <307083@nixpkgs.nixlore.dev>
References: <307083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307083#issuecomment-2094066884
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-307083-to-release-23.11 origin/release-23.11
cd .worktree/backport-307083-to-release-23.11
git switch --create backport-307083-to-release-23.11
git cherry-pick -x 867a336e0cbb260607394f457be7e331099b7a1c 73584c2510d3044cc9e7997e75a5bdb1864da3b1 9e0ab0983a910b9f2b2253cc5991cf89d7eebe9b 69d88e341d62f9ff51cb1151c1c5e863227d5d26 c92f9f41f5c2fa52572c53889b9824266693d7b4
```
