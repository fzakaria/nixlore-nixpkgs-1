From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torq: drop
Date: Sun, 24 Nov 2024 13:42:20 +0000
Message-ID: <358683.c2496010328@nixpkgs.nixlore.dev>
In-Reply-To: <358683@nixpkgs.nixlore.dev>
References: <358683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358683#issuecomment-2496010328
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358683-to-release-24.11 origin/release-24.11
cd .worktree/backport-358683-to-release-24.11
git switch --create backport-358683-to-release-24.11
git cherry-pick -x ce7cc9146eeee38df2b0160828b29b11c803bd45
```
