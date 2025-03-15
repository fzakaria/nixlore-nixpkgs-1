From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron-{source,bin,chromedriver}: 33.4.3 -> 33.4.5, 34.3.2 -> 34.3.3
Date: Sat, 15 Mar 2025 12:40:32 +0000
Message-ID: <389784.c2726496558@nixpkgs.nixlore.dev>
In-Reply-To: <389784@nixpkgs.nixlore.dev>
References: <389784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389784#issuecomment-2726496558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389784-to-release-24.11 origin/release-24.11
cd .worktree/backport-389784-to-release-24.11
git switch --create backport-389784-to-release-24.11
git cherry-pick -x c384a1a10ab0c368de1d8a7b2e62209d1eab44bc 79246b80432a79ecf838eec0446253614e576abe a4575e70640cd8bd85ca2be8ad769a3ef9936dcd 30b8a3e7804fc725b412c84b09db6d046398e223 59f009abe079eac8cddbcc6bac48aabc50692d2d e8d42eb913133c376b6035b67275c69a59010ee6
```
