From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad,mullvad-vpn : 2025.2 -> 2025.3
Date: Sun, 02 Mar 2025 00:39:36 +0000
Message-ID: <381541.c2692491378@nixpkgs.nixlore.dev>
In-Reply-To: <381541@nixpkgs.nixlore.dev>
References: <381541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381541#issuecomment-2692491378
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds are failing: https://hydra.nixos.org/eval/1812612?filter=mullvad&compare=1812546&full=
```
 > Submodule path 'wireguard-go-rs/libwg/wireguard-go': checked out '209814b584985679d7602387e6402b3a30b03014'
 > Submodule 'maybenot' (https://github.com/mullvad/maybenot) registered for path 'wireguard-go-rs/libwg/wireguard-go/maybenot'               
 > Cloning into '/nix/store/kx51xnfkhv141v4mpq7x0fkjjxch55dy-source/wireguard-go-rs/libwg/wireguard-go/maybenot'...                                                                                                                                 
 > remote: Enumerating objects: 63, done.
 > remote: Counting objects: 100% (63/63), done.                                                                       
 > remote: Compressing objects: 100% (58/58), done.
 > remote: Total 63 (delta 4), reused 28 (delta 1), pack-reused 0 (from 0)
 > Receiving objects: 100% (63/63), 202.33 KiB | 430.00 KiB/s, done.
 > Resolving deltas: 100% (4/4), done.
 > Submodule path 'wireguard-go-rs/libwg/wireguard-go/maybenot': checked out 'd40056adfa854d86e1d515d56e9a703090e2473c' 
 > Cloning into '/nix/store/kx51xnfkhv141v4mpq7x0fkjjxch55dy-source/dist-assets/binaries/apisocks5'...
 > fatal: could not read Username for 'https://github.com': No such device or address

```
