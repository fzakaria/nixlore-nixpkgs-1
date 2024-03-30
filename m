From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.6.9 -> 0.6.10
Date: Sat, 30 Mar 2024 00:48:58 +0000
Message-ID: <298348.c2027850253@nixpkgs.nixlore.dev>
In-Reply-To: <298348@nixpkgs.nixlore.dev>
References: <298348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298348#issuecomment-2027850253
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298348-to-release-23.11 origin/release-23.11
cd .worktree/backport-298348-to-release-23.11
git switch --create backport-298348-to-release-23.11
git cherry-pick -x 103d4f8a494025a585cb38ab018b44af98851496 7bb3c84eb3f415de57155674a4cb7a9c4296fbe1
```
