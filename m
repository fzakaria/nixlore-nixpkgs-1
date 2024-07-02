From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: add GPU support
Date: Tue, 02 Jul 2024 11:14:15 +0000
Message-ID: <322203.c2202802071@nixpkgs.nixlore.dev>
In-Reply-To: <322203@nixpkgs.nixlore.dev>
References: <322203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322203#issuecomment-2202802071
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we disable hardware acceleration at compile time:

https://github.com/NixOS/nixpkgs/blob/97c5d4cffffb0cb92f14ac514fe5ed31ae5585f0/pkgs/applications/networking/browsers/ladybird/default.nix#L137-L138

I'll try to enable it again and see if it works, after I do these higher priority tasks:

* [x] #318747
* [x] #324031
* [ ] #325045
