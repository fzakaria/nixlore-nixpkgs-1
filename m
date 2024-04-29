From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: 3.13.4 -> 3.13.5
Date: Mon, 29 Apr 2024 06:59:57 +0000
Message-ID: <297589.c2082010992@nixpkgs.nixlore.dev>
In-Reply-To: <297589@nixpkgs.nixlore.dev>
References: <297589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297589#issuecomment-2082010992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-297589-to-release-23.11 origin/release-23.11
cd .worktree/backport-297589-to-release-23.11
git switch --create backport-297589-to-release-23.11
git cherry-pick -x 9cf31fa3d38c35fadddb8a0808f43586be386b9e
```
