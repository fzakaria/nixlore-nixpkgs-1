From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose graphics drivers to coolercontrold
Date: Tue, 10 Jun 2025 13:13:40 +0000
Message-ID: <412720.c2959218366@nixpkgs.nixlore.dev>
In-Reply-To: <412720@nixpkgs.nixlore.dev>
References: <412720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412720#issuecomment-2959218366
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't test if this actually works, as I don't have nvidia hardware on supported systems.

Re: deprecating the `nvidiaSupport` option, looking at other examples in Nixpkgs:

Adding a nice deprecation note to the option in the option documentation:
https://github.com/NixOS/nixpkgs/blob/8280a972aab7fa862e1a2626ed39829ce611ad37/nixos/modules/services/networking/quicktun.nix#L94-L96

Having a warning emitted to users if the option is set:
https://github.com/NixOS/nixpkgs/blob/b7d23605af2b9884e7b67015a235a2316c4af99c/nixos/modules/services/networking/consul.nix#L185-L190
