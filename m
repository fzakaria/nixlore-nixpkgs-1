From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: updates
Date: Fri, 06 Jun 2025 16:29:41 +0000
Message-ID: <413995.c2949809106@nixpkgs.nixlore.dev>
In-Reply-To: <413995@nixpkgs.nixlore.dev>
References: <413995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413995#issuecomment-2949809106
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-413995-to-release-24.11 origin/release-24.11
cd .worktree/backport-413995-to-release-24.11
git switch --create backport-413995-to-release-24.11
git cherry-pick -x 07dd7435ee2a3fdef3f03227d121eb705d06bc7a 6d5dbf6fae055bd5f4d655c48c925d31ac8a01aa 7d88bd44155d663632aad535e32ad57156c994f3 0e153293e68b27add2f69228b9b4cc8dab615311 53cbc1a396c2bfaefa140b150a3492fd3c618c32 6d9e078ea6de978a7d8245e5ecf0c8ff4b715b5b e237be9a454d3ac772db3163d582faf582c1dc25 84093de5993565084a19f4bc1776b885ff71ed88 308e77ddac6ade9b4771711c16f8e603bd3fbfb9
```
