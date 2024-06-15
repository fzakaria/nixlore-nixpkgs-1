From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.20 -> 3.0.21, add maintainer
Date: Sat, 15 Jun 2024 07:43:21 +0000
Message-ID: <319262.c2169185540@nixpkgs.nixlore.dev>
In-Reply-To: <319262@nixpkgs.nixlore.dev>
References: <319262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319262#issuecomment-2169185540
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-319262-to-release-23.11 origin/release-23.11
cd .worktree/backport-319262-to-release-23.11
git switch --create backport-319262-to-release-23.11
git cherry-pick -x 62b3c73a4e0e9ddc92de1c165492fce00c5027c4 ae916af7bebac5481cc998980dc7e124572e4d33
```
