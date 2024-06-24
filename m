From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Mon, 24 Jun 2024 14:18:12 +0000
Message-ID: <321304.c2186693877@nixpkgs.nixlore.dev>
In-Reply-To: <321304@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#issuecomment-2186693877
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The patches present in this derivation have now been merged upstream in [619](https://github.com/pytask-dev/pytask/pull/619) and [620](https://github.com/pytask-dev/pytask/pull/620). They will be present in version 0.5.1 which has not been rolled out yet. Not sure what common practice is in nixpkgs for this:~~
1. ~~Do nothing, ship the patches until 0.5.1 drops~~
2. ~~Wait to init until 0.5.1 drops~~
3. ~~Ship a git version of the package~~
4. ~~Something else that I'm not thinking about~~

Version 0.5.1 is now out, rebased commit to reflect this.
