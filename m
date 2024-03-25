From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.66.2 -> 1.70.2
Date: Mon, 25 Mar 2024 02:54:27 +0000
Message-ID: <298724.c2017120707@nixpkgs.nixlore.dev>
In-Reply-To: <298724@nixpkgs.nixlore.dev>
References: <298724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298724#issuecomment-2017120707
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-23.11
> git worktree add -d .worktree/backport-298724-to-release-23.11 origin/release-23.11
> cd .worktree/backport-298724-to-release-23.11
> git switch --create backport-298724-to-release-23.11
> git cherry-pick -x 7f6fd46ab697081bca68f79bcd8d0db69b2fdf2e
> ```


How is this even possible... Just 2 lines change?!
