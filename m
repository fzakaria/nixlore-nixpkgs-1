From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.6.1 -> 3.6.4
Date: Fri, 08 Dec 2023 23:27:04 +0000
Message-ID: <272095.c1847967796@nixpkgs.nixlore.dev>
In-Reply-To: <272095@nixpkgs.nixlore.dev>
References: <272095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272095#issuecomment-1847967796
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272095-to-release-23.11 origin/release-23.11
cd .worktree/backport-272095-to-release-23.11
git switch --create backport-272095-to-release-23.11
git cherry-pick -x 7ad508ade792c2a264339d0df92e40563d31db70
```
