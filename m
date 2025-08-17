From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sun, 17 Aug 2025 08:41:01 +0000
Message-ID: <423933.c3194232594@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3194232594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this blocks the `nixos-unstable` channel now.  Example log:
https://hydra.nixos.org/build/305191719/nixlog/1
Example test command:
```bash
nix build -f. nixosTests.allDrivers.initrd-secrets.pigz
```
