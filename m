From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Sun, 10 Mar 2024 22:44:29 +0000
Message-ID: <293339.c1987388137@nixpkgs.nixlore.dev>
In-Reply-To: <293339@nixpkgs.nixlore.dev>
References: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339#issuecomment-1987388137
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried with `gamescope.enable` instead of `steam.gamescopeSession`?

The latter is meant to launch gamescope has a full window manager/compositor with steam as the sole executable, where you seem to want to use it inside an alternate/existing compositor to be launched within steam.
