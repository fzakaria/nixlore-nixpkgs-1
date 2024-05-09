From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 09 May 2024 13:13:12 +0000
Message-ID: <309937.c2102635869@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2102635869
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! Run `git reflog`. This will open up a log of the git commands you've done. Afterwards, you just need to find which line was the one before the merge conflict and then copy the "HEAD." It will look something like this: `HEAD@{X}`. After that, you will just need to run `git reset --hard HEAD@{X}`, which allows you to essentially "go back in time" and redo the rebase again, and then you can force push the changes.
