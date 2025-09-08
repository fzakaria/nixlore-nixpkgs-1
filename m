From: "GrandtheUK" <GrandtheUK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Mon, 08 Sep 2025 11:14:33 +0000
Message-ID: <414394.c3265813565@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3265813565
X-GitHub-Login: GrandtheUK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note:
> 
> https://github.com/GrandtheUK/refind-nix
> 
> which directly uses the `refind-install` script, which I think we should use at some point.

looking at the code in my repo i check canTouchEfiVariables to make sure then i just run it and delete the default config to write my own based on the generations. Also it generates a main boot option (current generation) and another which is a submenu of all other generations it can find (similar to grub) though that section is broken in my flake right now
