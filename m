From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 16:53:39 +0000
Message-ID: <356622.c2491769384@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2491769384
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i just got around to test building this, and got an error.
> 
> Btw, the reason your GApps thing didnt work is because you arent using the unstable branch. At least im pretty sure you are making and testing this on stable NixOS, but when this gets merged and build, it does so on unstable, so you should use that for making PRs here.
> 

Oh, so while my system is running 100% unstable, the branch that I trigger the build process on nixos fork locally was stable, ha! did not realized that.

probably also related to this other error you have, gonna switch the branch and test it out later.

~so putting this one together, the update-pyfa-2.61.0 should not be merged to master, but to unstable?~ (and since I branch out from master to write this one, also gonna rebase it against nixos-unstable)

btw I do appreciate the the help/directions on it! thanks.
