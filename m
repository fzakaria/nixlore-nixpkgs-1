From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-direnv should not bundle nix
Date: Wed, 29 Nov 2023 20:07:11 +0000
Message-ID: <270741.c1832625679@nixpkgs.nixlore.dev>
In-Reply-To: <270741@nixpkgs.nixlore.dev>
References: <270741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270741#issuecomment-1832625679
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we just remove the `NIX_BIN_PREFIX` `direnvrc` wrapper, then we don't actually have to make any changes to the nixos/home-manager modules. I think it's reasonable to expect `nix` to be in `PATH` on any system where people would actually want to use `nix-direnv`.
