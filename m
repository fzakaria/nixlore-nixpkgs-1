From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Mon, 21 Apr 2025 06:09:56 +0000
Message-ID: <400164.c2817719911@nixpkgs.nixlore.dev>
In-Reply-To: <400164@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#issuecomment-2817719911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400164-to-release-24.11 origin/release-24.11
cd .worktree/backport-400164-to-release-24.11
git switch --create backport-400164-to-release-24.11
git cherry-pick -x 540ddbcf2ff3d194d190bab59ecadf14b1532681 47f000d991220f689bbfb32406cdc4a24b83ac3c b4515ff6c24516b4a19262239a5002d9553ca750 30eb01e120bfa3180542bf6fade9b35c970913f8 ac04a5c492f7668882e99c0b5075aaa81a434713 3218a4204f02eb8a2f78ec5671207682cc694c2f
```
