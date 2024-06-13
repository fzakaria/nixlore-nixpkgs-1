From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Thu, 13 Jun 2024 06:22:47 +0000
Message-ID: <319440.c2164577473@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-2164577473
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nixos-rebuild switch --repair` for a long while, it finally completed, and the problem has solved itself. Maybe a result of some sort of corruption of the Nix store? Hopefully anyone googling finds this to be a useful hint if you run into this one.

It should also be noted that `--repair` is not present on the man page for `nixos-rebuild` -- perhaps because it was removed and then later re-added?
