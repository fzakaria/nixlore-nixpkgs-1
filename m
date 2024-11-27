From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.1 -> 2.1.2
Date: Wed, 27 Nov 2024 20:22:35 +0000
Message-ID: <359447.c2504713821@nixpkgs.nixlore.dev>
In-Reply-To: <359447@nixpkgs.nixlore.dev>
References: <359447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359447#issuecomment-2504713821
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

```sh
nix-store -r /nix/store/q7bx3ry345zfvc9yar51g16w11almvz1-gk-cli-2.1.2 \
--option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
--option trusted-public-keys '
nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
'
```

I tried several subcommand using `/nix/store/q7bx3ry345zfvc9yar51g16w11almvz1-gk-cli-2.1.2/bin/gk` them works like before (the ones that was broken are still broken, the ones that worked still work)
