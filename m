From: "Ruin0x11" <Ruin0x11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add EasyRPG core
Date: Sat, 17 Feb 2024 18:52:08 +0000
Message-ID: <289443.c1950282479@nixpkgs.nixlore.dev>
In-Reply-To: <289443@nixpkgs.nixlore.dev>
References: <289443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289443#issuecomment-1950282479
X-GitHub-Login: Ruin0x11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ python update_cores.py easyrpg
Running with 8 threads!
Getting repo hash for 'easyrpg'...
Error while updating EasyRPG/Player: usage: nix-prefetch-github [-h] [--fetch-submodules] [--no-fetch-submodules]
                           [--leave-dot-git] [--no-leave-dot-git]
                           [--deep-clone] [--no-deep-clone] [--verbose]
                           [--nix] [--json] [--version] [--rev REV]
                           owner repo
nix-prefetch-github: error: unrecognized arguments: --meta
```

I added the package with `nix-shell -p python3 nix-prefetch-github`, but I'm not sure it's correct.
