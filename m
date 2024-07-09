From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 24.1.1 -> 24.1.2
Date: Tue, 09 Jul 2024 05:09:13 +0000
Message-ID: <325718.r2165028984@nixpkgs.nixlore.dev>
In-Reply-To: <325718@nixpkgs.nixlore.dev>
References: <325718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325718#pullrequestreview-2165028984
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome, tested on x86_64-linux, works as expected.

Just a minor nit with git: please squash your commit so there's a single commit that updates the version and the hashes with the first commit message (*dbeaver-bin: 24.1.1 -> 24.1.2*).
You can do this by changing the last 2 commits with rebase: `git rebase --interactive HEAD~2`. It will open a file where you can modify commits, change `pick 1a5f4ebd65eb dbeaver-bin: 24.1.1 -> 24.1.2` to `squash 1a5f4ebd65eb dbeaver-bin: 24.1.1 -> 24.1.2` then save and exit the file. A new file will open, change the commit message accordingly, save and exit. Now you can check if you did it right with `git log`, you should see only 1 commit related to dbeaver. You can `git push --force` to upload the commits.
