From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Wed, 01 Jan 2025 23:43:15 +0000
Message-ID: <368638.c2567185107@nixpkgs.nixlore.dev>
In-Reply-To: <368638@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#issuecomment-2567185107
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully created the build-from-source PR, so I don't know if we still want to do this.

Also, for future reference, you should not "merge" your branch with master, but rebase on top of it.

You can fix it by dropping your last commit (the merge commit) with `git reset HEAD~ --hard` and then doing `git rebase upstream/master` to rebase instead of doing a merge.

(You might want to first update upstream/master to the latest commit by doing `git fetch --all`)
