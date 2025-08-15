From: "Ethorbit" <Ethorbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: taggui
Date: Fri, 15 Aug 2025 20:06:50 +0000
Message-ID: <321938.c3192595549@nixpkgs.nixlore.dev>
In-Reply-To: <321938@nixpkgs.nixlore.dev>
References: <321938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321938#issuecomment-3192595549
X-GitHub-Login: Ethorbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without a `setup.py` it is a bit of complex to package

I have ported taggui v1.33.0 to [my Nix packages flake](https://github.com/Ethorbit/nix-packages).

---
Package: [taggui](https://github.com/Ethorbit/nix-packages/blob/main/pkgs/applications/editors/taggui/default.nix)

Dependencies that were missing from the nix repo, which I ported as well:
* [gptqmodel](https://github.com/Ethorbit/nix-packages/tree/main/pkgs/development/python-modules/gptqmodel/default.nix)
* [device-smi](https://github.com/Ethorbit/nix-packages/blob/main/pkgs/development/python-modules/device-smi/default.nix)
* [logbar](https://github.com/Ethorbit/nix-packages/blob/main/pkgs/development/python-modules/logbar/default.nix)
* [tokenicer](https://github.com/Ethorbit/nix-packages/tree/main/pkgs/development/python-modules/tokenicer/default.nix)
* [random-word](https://github.com/Ethorbit/nix-packages/tree/main/pkgs/development/python-modules/random-word/default.nix)
 ---

Feel free to import the flake and add:
```nix
environment.systemPackages = [ ethorbit.taggui ];
```

Usage: use the taggui desktop entry
