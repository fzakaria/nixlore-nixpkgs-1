From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sat, 13 Dec 2025 21:39:20 +0000
Message-ID: <344025.c3649836531@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3649836531
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant it was working for me not long ago and [these](https://gitlab.com/Nick1296/nixos-conf/-/blob/master/nixos/modules/KDE.nix) are my modules for KDE, take a look especially to the modules that are enabled if kde-pim.enable is true. The module you are looking for should be `akonadi-calendar` but I am not 100% sure

If that does not work I am happy to try to test things out and help!
