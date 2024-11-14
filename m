From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Thu, 14 Nov 2024 07:51:05 +0000
Message-ID: <348979.c2475643855@nixpkgs.nixlore.dev>
In-Reply-To: <348979@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#issuecomment-2475643855
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KSJ2000, rebasing onto master is the preferred way: 

1. [Sync your GitHub fork](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/syncing-a-fork)
2. Pull the new commits: `git switch master && git pull`.
3. For each branch:
    a. `git switch` to your branch
    b. `git rebase master && git push --force-with-lease`
