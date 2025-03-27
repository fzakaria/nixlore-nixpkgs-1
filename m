From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Thu, 27 Mar 2025 22:20:30 +0000
Message-ID: <386645.c2759657786@nixpkgs.nixlore.dev>
In-Reply-To: <386645@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#issuecomment-2759657786
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build now. And it works as well.

Its hard to test for anyone coming after me who wants to test.

So here a little guide:
1. Install, not use in a shell of any kind (Steam needs to be able to see it in path and start it)
2. Change the "Launch Options" of the Game on Steam to `MinEdLauncher %command% /autorun /autoquit /edo` or use /edh if you dont own Odyssey
3. Start the Game, see if it starts
(Dont do the bit where you start the launcher in a terminal emulator like the README suggests, its not needed and also didnt really work for me specifically, but thats definetly not an issue with the package or program)

If you dont use Steam for this game check the README in the repo, it explains everything. 
If you dont own Elite Dangerous, you cant test this at all.

Since only people who own the Game can properly test this, i want to make very very clear to any potential merger: Im a Maintainer of more than one package in nixpkgs and entirely vouch for the functionality of this program packaged in this way.
