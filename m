From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 13:54:36 +0000
Message-ID: <393480.c2761436477@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761436477
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's an interesting data point. Do you know on what nixpkgs version (commit) you are?
>

I wasn't sure how to check this so I googled and found this `nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'`.
This is the output I get: `"25.05pre773343.1750f3c1c894"`
and when I do `nix-channel --list` I get this: `nixpkgs https://nixos.org/channels/nixpkgs-unstable`

Please I'm new to nix, forgive me if I'm doing something wrong here.
