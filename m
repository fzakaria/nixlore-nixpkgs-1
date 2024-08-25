From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Sun, 25 Aug 2024 13:05:02 +0000
Message-ID: <334674.c2308828644@nixpkgs.nixlore.dev>
In-Reply-To: <334674@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#issuecomment-2308828644
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

result of `nixpkgs-lint --include-unfinished-lints pkgs/development/python-modules/{proton-vpn-killswitch-network-manager-wireguard,proton-vpn-network-manager-wireguard}` [1](https://github.com/natsukium/nixpkgs-lint/tree/620731fc7ec66b0c67e6b8ea039545f71ea78409)
```
Advice: python package in nativeBuildInputs
    ╭─[pkgs/development/python-modules/proton-vpn-killswitch-network-manager-wireguard/default.nix:33:5]
    │
 30 │ ╭─▶   nativeBuildInputs = [
    ┆ ┆   
 33 │ │       setuptools
    │ │       ─────┬────  
    │ │            ╰────── move this from nativeBuildInputs to build-system
 34 │ ├─▶   ];
    │ │          
    │ ╰────────── part of this list
────╯
Advice: python package in nativeBuildInputs
    ╭─[pkgs/development/python-modules/proton-vpn-network-manager-wireguard/default.nix:28:5]
    │
 25 │ ╭─▶   nativeBuildInputs = [
    ┆ ┆   
 28 │ │       setuptools
    │ │       ─────┬────  
    │ │            ╰────── move this from nativeBuildInputs to build-system
 29 │ ├─▶   ];
    │ │          
    │ ╰────────── part of this list
────╯
```
