From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Fri, 26 Jul 2024 14:56:52 +0000
Message-ID: <312381.c2252944588@nixpkgs.nixlore.dev>
In-Reply-To: <312381@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#issuecomment-2252944588
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is now ready. I still have some questions though :-) The main one is whether or not I should keep it in "all-packages.nix"

> Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

For some reason, this script says "nothing to build". As the build is broken since ages, I believe we don't really need to check dependent packages ;-)
