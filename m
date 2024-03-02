From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddcci-plasmoid: init at 0.1.10
Date: Sat, 02 Mar 2024 09:44:31 +0000
Message-ID: <283006.c1974748459@nixpkgs.nixlore.dev>
In-Reply-To: <283006@nixpkgs.nixlore.dev>
References: <283006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283006#issuecomment-1974748459
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git rebase -i origin/master` and remove all the commits except yours.

Thanks, man. I wanted to update the branch to switch from kf5 to kf6, because `ddcci-plasmoid` has a version for plasma 6. Returning to the discussion of whether we need this, I think yes, because the ddcci kernel module does not detect the monitor if it does not respond within 60ms at the time of boot, so there is an undefined behaviour and driver are not always loaded.
Overriding powerdevil is also not the best idea, as far as I understand.
The plasmoid works well and always, so I like it.
If we decide that we need it, then I will update the version and switch to kf6. If not, then I will close the PR.
