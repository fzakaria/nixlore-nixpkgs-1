From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-unstable: Nerd fonts characters are blank in pkgs.nerd-fonts.jetbrains-mono
Date: Sat, 21 Dec 2024 05:55:21 +0000
Message-ID: <366979.c2558012614@nixpkgs.nixlore.dev>
In-Reply-To: <366979@nixpkgs.nixlore.dev>
References: <366979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366979#issuecomment-2558012614
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally the two programs that I tried and wouldn't display nerd fonts on the unstable branch were konsole and vscodium. Now konsole has decided that it will load the nerd fonts but vscodium still won't, but it will if I switch back to stable. This whole thing is just so bizarre.

Edit: `fc-cache -rf` could have been what fixed konsole but it had no effect on vscodium
