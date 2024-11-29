From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nextcloud: Update apps
Date: Fri, 29 Nov 2024 14:30:40 +0000
Message-ID: <360095.c2507930642@nixpkgs.nixlore.dev>
In-Reply-To: <360095@nixpkgs.nixlore.dev>
References: <360095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360095#issuecomment-2507930642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-360095-to-release-24.05 origin/release-24.05
cd .worktree/backport-360095-to-release-24.05
git switch --create backport-360095-to-release-24.05
git cherry-pick -x 2deaa487264cb1c1ad0406a7ddcbf8863f84c882 2d7406c6827a73e5789f5c575b10c4186c6b0f49 98bbdd1246eb06223e8ff2b98ad8e91200892319
```
