From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Fri, 28 Feb 2025 11:43:48 +0000
Message-ID: <377595.c2690436396@nixpkgs.nixlore.dev>
In-Reply-To: <377595@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#issuecomment-2690436396
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module will only get the function name from the string (maybe a few assertions to ensure every item in that list is actually a function call), and write the whole thing to a file. No need for specifying anything in an attr, thus reducing the size of the module and reducing our maintenance workload if Fish adds new features to the function syntax.

I'm still rather new to Nix code so I wouldn't really know how to implement all that. It sounds like it would have to do some parsing of the Fish code, which seems rather elaborate and fragile.
