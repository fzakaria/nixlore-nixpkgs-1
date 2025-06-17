From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Tue, 17 Jun 2025 12:37:58 +0000
Message-ID: <347797.c2980214958@nixpkgs.nixlore.dev>
In-Reply-To: <347797@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#issuecomment-2980214958
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romner-set I can't evaluate this module right now

`nix-instantiate --show-trace --eval --strict -E 'let pkgs = (builtins.getFlake "github:NixOS/nixpkgs/master").legacyPackages.aarch64-linux; in (pkgs.nixos ./vpp-config.nix).config.services.vpp.instances.main.settingsFile'`

`error: expected a set but found a string: "set int state vlan1 up\nset int state vlan2 up\nset int ip addr vlan1 fd01::1/64\nset int ip addr vlan2 fd02::1/64\n"`

https://gist.github.com/Kamillaova/fa1160f362d214ea41444bc98e6badb1
