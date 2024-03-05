From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Tue, 05 Mar 2024 14:08:11 +0000
Message-ID: <293339.c1978853460@nixpkgs.nixlore.dev>
In-Reply-To: <293339@nixpkgs.nixlore.dev>
References: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339#issuecomment-1978853460
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very odd. `bwrap` just uses `pwd` here. https://github.com/NixOS/nixpkgs/blob/b8697e57f10292a6165a20f03d2f42920dfaf973/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L214
