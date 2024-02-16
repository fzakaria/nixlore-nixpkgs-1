From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Fri, 16 Feb 2024 12:30:53 +0000
Message-ID: <289190.c1948305330@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-1948305330
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 289190` at 3278f8fc run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python313 <https://gist.github.com/natsukium/f7a8e79697b2340cd152c4f10d634253>

--------

Result of `nixpkgs-review pr 289190 --extra-nixpkgs-config '{
  packageOverrides = pkgs: rec {
    python313 = pkgs.python313.override { enableGIL = false; };
  };
}'` at 8837f2fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python313
- python313.debug
- python313Full
- python313Full.debug

--------

Result of `nixpkgs-review pr 289190 --extra-nixpkgs-config '{
  packageOverrides = pkgs: rec {
    python313 = pkgs.python313.override { enableGIL = false; };};
  }'` at 8837f2fe run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python313
- python313Full

--------

Result of `nixpkgs-review pr 289190 --extra-nixpkgs-config '{
  packageOverrides = pkgs: rec {
    python313 = pkgs.python313.override { enableGIL = false; };
  };
}'` at 8837f2fe run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python313
- python313Full
