From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xanmod_stable fails to build with ZFS support.
Date: Thu, 05 Sep 2024 10:49:14 +0000
Message-ID: <338764.c2331209012@nixpkgs.nixlore.dev>
In-Reply-To: <338764@nixpkgs.nixlore.dev>
References: <338764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338764#issuecomment-2331209012
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was aware. I did try `pkgs.linuxPackages_xanmod`, which was unfruitful last time I tried.

It would be useful to have an option like `config.boot.zfs.package.latestCompatibleLinuxPackages;`, but for other kernels, via an argument passed to the module. Would that be possible, do you think - maybe I should open an feature request?
