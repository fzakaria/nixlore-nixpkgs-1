From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 124.0b8 -> 124.0b9
Date: Tue, 12 Mar 2024 23:11:31 +0000
Message-ID: <295421.c1992722116@nixpkgs.nixlore.dev>
In-Reply-To: <295421@nixpkgs.nixlore.dev>
References: <295421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295421#issuecomment-1992722116
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295421-to-release-23.11 origin/release-23.11
cd .worktree/backport-295421-to-release-23.11
git switch --create backport-295421-to-release-23.11
git cherry-pick -x 9b526a41a7abaa4d6b2a8029c7b8414d35285978 c58b1e80ed2f2c03c0052cc3d66928ca57c2cfe7 95f1fdbbc2e5a82d5f4c20526d7f33a3340b2487 aa8d815f67628b9652a27277e661a380a7437d65
```
