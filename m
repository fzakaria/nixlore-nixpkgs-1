From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some displays not recognized anymore after update
Date: Fri, 02 Aug 2024 14:20:47 +0000
Message-ID: <299944.c2265503699@nixpkgs.nixlore.dev>
In-Reply-To: <299944@nixpkgs.nixlore.dev>
References: <299944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299944#issuecomment-2265503699
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me on a 2080 Ti and 5600X.

```sh
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240730.cf05eea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(carl): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/z3vrsz16ypv60m2pp0gi7x7gpx40gfh1-source`
```

After `hardware.nvidia.modesetting.enable = true;` resolution was set for my display but lots of graphical glitches.
