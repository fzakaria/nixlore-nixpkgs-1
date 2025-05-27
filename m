From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: add to release-cuda
Date: Tue, 27 May 2025 09:09:59 +0000
Message-ID: <411311.c2911773352@nixpkgs.nixlore.dev>
In-Reply-To: <411311@nixpkgs.nixlore.dev>
References: <411311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411311#issuecomment-2911773352
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For documentation purposes, does gimp3 have any features using cuda, or is it just dependencies? I do see there's a cache-miss ofc
```console
❯ nix path-info --derivation -I nixpkgs=flake:github:NixOS/nixpkgs/nixos-25.05 -f "<nixpkgs>" gimp3 --arg config '{ cudaSupport = true; allowUnfree = true; }'
/nix/store/282k9mpkhym5hyg8vxbynk1ljw727b74-gimp-3.0.2.drv
❯ nix path-info --derivation -I nixpkgs=flake:github:NixOS/nixpkgs/nixos-25.05 -f "<nixpkgs>" gimp3
/nix/store/zibz8yikqsj6vlxl4r06jkk6513br7mc-gimp-3.0.2.drv
```
