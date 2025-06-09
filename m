From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil2d: ffmpeg dependency missing
Date: Mon, 09 Jun 2025 15:20:20 +0000
Message-ID: <411051.c2956115047@nixpkgs.nixlore.dev>
In-Reply-To: <411051@nixpkgs.nixlore.dev>
References: <411051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411051#issuecomment-2956115047
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm testing with the Graphical ISO live image. Just boot it up and install pencil2d with nix-env. It will work for me, but only if I manually install nixos.ffmpeg_6 in addition to nixos.pencil2d.

I have attached a PR #415250 that hopefully fixes this. Easiest way to test would be to clone nixpks on a NixOS system and run `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 415260"` from the repository root. This should fetch the patched package, build it, and give you a shell from which it is available, as `results/pencil2d-x86_64-linux/bin/pencil2d`. Also, it generates a Markdown review report template that you could copy onto the PR to leave your review if you wish.
