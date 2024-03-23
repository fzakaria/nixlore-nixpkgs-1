From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 124.0b9 -> 125.0b3
Date: Sat, 23 Mar 2024 00:31:16 +0000
Message-ID: <298186.c2016226253@nixpkgs.nixlore.dev>
In-Reply-To: <298186@nixpkgs.nixlore.dev>
References: <298186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298186#issuecomment-2016226253
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298186-to-release-23.11 origin/release-23.11
cd .worktree/backport-298186-to-release-23.11
git switch --create backport-298186-to-release-23.11
git cherry-pick -x 8d541806d3a42132788334d6ec0189833454d2cb c9ee77b7762d288891c61cd99c6c25be62522f8b 40ac4de3992fd88dfbffc08faddbe16e5ba0e007 0814d0f02e44f202ae0a42c62fa6324241415b69
```
