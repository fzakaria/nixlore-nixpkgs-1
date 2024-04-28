From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.rsyncd.port` doesn't change the port
Date: Sun, 28 Apr 2024 22:03:32 +0000
Message-ID: <304293.c2081670948@nixpkgs.nixlore.dev>
In-Reply-To: <304293@nixpkgs.nixlore.dev>
References: <304293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304293#issuecomment-2081670948
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after quickly looking through the [module](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/network-filesystems/rsyncd.nix) i don't see any obvious reasons why it shouldn't work... @Darkflicker are you able to dig into this a bit?
