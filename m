From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pufferpanel: Issue adding admin user
Date: Mon, 13 May 2024 07:53:08 +0000
Message-ID: <311272.c2106888101@nixpkgs.nixlore.dev>
In-Reply-To: <311272@nixpkgs.nixlore.dev>
References: <311272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311272#issuecomment-2106888101
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm sorry if I made it unclear from the documentation, yes, `pufferpanel user add` should be run either as root or pufferpanel user (that is, with enough privileges to access its data directory), and database must be initialized prior to this.

For example, see NixOS tests:
https://github.com/NixOS/nixpkgs/blob/6bc8c8a7ac13182ee24a5e2caab7ad739f1c55c5/nixos/tests/pufferpanel.nix#L62
