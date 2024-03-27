From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux kernels 2024-03-05
Date: Wed, 27 Mar 2024 05:58:47 +0000
Message-ID: <298948.c2022016388@nixpkgs.nixlore.dev>
In-Reply-To: <298948@nixpkgs.nixlore.dev>
References: <298948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298948#issuecomment-2022016388
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298948-to-release-23.11 origin/release-23.11
cd .worktree/backport-298948-to-release-23.11
git switch --create backport-298948-to-release-23.11
git cherry-pick -x c7a64c7213bdd765b90641549f5365b78b779776 51390627059ad7d288e04b85b3fc75ca95d2ca0e fb2f48c42b2dc62cec14feff8c687368246c3f67 c9729a3d77cfa2722ae9c0ad4c23cc3027359cca
```
