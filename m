From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 23:19:08 +0000
Message-ID: <313497.c2257169745@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257169745
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something still seems to be broken, though, it still fail(ed/s) to eval on my (flake-based) config. Whereas the `nix eval $(dirname $(realpath /etc/nixos/flake.nix))#nixosConfigurations.$(hostname).options.<optionName>.definitionsWithLocations` oneliner works fine.

I'll try to get an MWE together, once I get some more time.
