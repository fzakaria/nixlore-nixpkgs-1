From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 28 Feb 2024 12:38:45 +0000
Message-ID: <278454.c1968899041@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1968899041
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278454-to-release-23.11 origin/release-23.11
cd .worktree/backport-278454-to-release-23.11
git switch --create backport-278454-to-release-23.11
git cherry-pick -x be1320f4285720b694ebb176b3d1c7d408de3b60 c1373dd3abaa278382a45b35b9bd42d38e963707 4ebf2b54b09589e35eccb1a565bfb124cb7d09ba ba9431edf8c436efebe139ebb7aa5182952078da aeb79caaf67e8aa73ac7b4b0a477f38b4d0cab09
```
