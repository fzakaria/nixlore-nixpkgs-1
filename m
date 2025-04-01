From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.3.27 -> 2025.3.31
Date: Tue, 01 Apr 2025 12:12:11 +0000
Message-ID: <395110.c2769156724@nixpkgs.nixlore.dev>
In-Reply-To: <395110@nixpkgs.nixlore.dev>
References: <395110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395110#issuecomment-2769156724
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-24.11
> git worktree add -d .worktree/backport-395110-to-release-24.11 origin/release-24.11
> cd .worktree/backport-395110-to-release-24.11
> git switch --create backport-395110-to-release-24.11
> git cherry-pick -x 4b8d970047a705a59b735fdedc8cad38a089fd0b
> ```

@SuperSandro2000 is the bot talking to me or can I delete my branch?
