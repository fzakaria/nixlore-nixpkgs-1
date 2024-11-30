From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: 4.4.1 -> 4.4.3
Date: Sat, 30 Nov 2024 12:08:45 +0000
Message-ID: <334639.c2508940122@nixpkgs.nixlore.dev>
In-Reply-To: <334639@nixpkgs.nixlore.dev>
References: <334639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334639#issuecomment-2508940122
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334639-to-release-24.05 origin/release-24.05
cd .worktree/backport-334639-to-release-24.05
git switch --create backport-334639-to-release-24.05
git cherry-pick -x c4f70c3c275cc6ede5e190f8b3ad2a7817c5ef9c 55e7c6155a91eb6b3a9f400cbc830c7271da5983
```
