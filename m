From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 11.1.0 -> 11.1.1
Date: Sun, 01 Jun 2025 15:37:45 +0000
Message-ID: <411344.c2927431734@nixpkgs.nixlore.dev>
In-Reply-To: <411344@nixpkgs.nixlore.dev>
References: <411344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411344#issuecomment-2927431734
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be backported to stable?

The stable gitkraken builds **infinitely** currently on stable 25.04:

```
[malix@nixos:/etc/nixos]$ nix-shell -p gitkraken
these 2 derivations will be built:
  /nix/store/lizlkjlnyqlcf94ghm4s7sf52p2asspy-source.drv
  /nix/store/7077yhqx606g8d7p5rh5d8f2zfhiwmc8-gitkraken-11.1.0.drv
building '/nix/store/lizlkjlnyqlcf94ghm4s7sf52p2asspy-source.drv'...

trying https://release.axocdn.com/linux/GitKraken-v11.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^X^Cerror: interrupted by the user
```

_Same thing happening when adding the package in `configuration.nix` on NixOS_
