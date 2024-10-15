From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-sshfs-nvim: init at 2024-08-29
Date: Tue, 15 Oct 2024 18:09:25 +0000
Message-ID: <348018.c2414690818@nixpkgs.nixlore.dev>
In-Reply-To: <348018@nixpkgs.nixlore.dev>
References: <348018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348018#issuecomment-2414690818
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran the update script, but now it says that there are merge conflicts with the PR. Did I do something wrong?

@Rose-David The update script also commits the changed files by default (use the `-n` flag to disable this in the future).
Please delete those generated commits, to delete the last 2 commits you can run `git reset HEAD~2`. Then only commit the `remote-sshfs-nvim` addition in `generated.nix`. After that you need to force push.
