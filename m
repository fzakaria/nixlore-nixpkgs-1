From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron{-source,-bin,-chromedriver}: 33.3.2 -> 33.4.0, 34.0.2 -> 34.1.1
Date: Tue, 11 Feb 2025 14:32:06 +0000
Message-ID: <380954.c2650995570@nixpkgs.nixlore.dev>
In-Reply-To: <380954@nixpkgs.nixlore.dev>
References: <380954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380954#issuecomment-2650995570
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380954-to-release-24.11 origin/release-24.11
cd .worktree/backport-380954-to-release-24.11
git switch --create backport-380954-to-release-24.11
git cherry-pick -x d7b808e6ebb2492c24be137424bf42f38295e8a7 5d383f65f173b15ad5c1e8333a7f9624d82f50bc cd2b7bdda1908a600ce72398af9f66ff3bb85140 48d12773b57e9b77fe1c346991735437eeacf1cd 66787fd6fb0cd49f3afdf950700139e60a085686
```
