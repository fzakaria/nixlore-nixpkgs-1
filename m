From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutterPackages-source.*.engine`: no `/out/host_*/gen/` in engine output?
Date: Mon, 25 Nov 2024 15:48:04 +0000
Message-ID: <358937.c2498383338@nixpkgs.nixlore.dev>
In-Reply-To: <358937@nixpkgs.nixlore.dev>
References: <358937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358937#issuecomment-2498383338
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like we remove the gen directory.

https://github.com/NixOS/nixpkgs/blob/8c64c8887fd3c24b97781b49cc8ef87b283fc3bd/pkgs/development/compilers/flutter/engine/package.nix#L305

I think this was to save space, upstream doesn't have any information on packaging the engine so I'm not surprised we ran into this. Although, this is the first time I've seen this fail like this.
