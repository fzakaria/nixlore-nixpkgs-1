From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: set libfdk build flag and add the license for it
Date: Fri, 12 Jan 2024 06:46:11 +0000
Message-ID: <278127.c1888519961@nixpkgs.nixlore.dev>
In-Reply-To: <278127@nixpkgs.nixlore.dev>
References: <278127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278127#issuecomment-1888519961
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278127-to-release-23.11 origin/release-23.11
cd .worktree/backport-278127-to-release-23.11
git switch --create backport-278127-to-release-23.11
git cherry-pick -x d7886c5d8744578c859be099e4f147f2bb3664ab
```
