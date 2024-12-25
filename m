From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_24: 2.24.10 -> 2.24.11
Date: Wed, 25 Dec 2024 21:14:34 +0000
Message-ID: <364176.c2562001221@nixpkgs.nixlore.dev>
In-Reply-To: <364176@nixpkgs.nixlore.dev>
References: <364176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364176#issuecomment-2562001221
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is very weird but any idea why the manual-nixos-v2 test now fails to build nix `/nix/store/2yqp6qnxjkm2jxxywh20m30pp8kvksz7-nix-2.24.11.drv` [here](https://github.com/NixOS/nixpkgs/actions/runs/12338986076/job/34434628288), [here](https://github.com/NixOS/nixpkgs/actions/runs/12338716043/job/34434035603), [here](https://github.com/NixOS/nixpkgs/actions/runs/12338629873/job/34434117953), [here](https://github.com/NixOS/nixpkgs/actions/runs/12338195695/job/34432853335) with `build-remote-input-addressed` test failing? (I cannot reproduce the failure locally yet)
> 
> Edit: This is now [built](https://hydra.nixos.org/build/282169832) by Hydra and [restarting](https://github.com/NixOS/nixpkgs/actions/runs/12338629873/job/34443837897) the CI works for me now since the build is cached so 🤷

Maybe because of runner image changes?

https://github.com/NixOS/nix/pull/12051
