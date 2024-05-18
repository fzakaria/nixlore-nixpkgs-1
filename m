From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.gmic: 3.3.5 -> 3.3.6
Date: Sat, 18 May 2024 06:34:08 +0000
Message-ID: <311734.c2118663822@nixpkgs.nixlore.dev>
In-Reply-To: <311734@nixpkgs.nixlore.dev>
References: <311734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311734#issuecomment-2118663822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason we're [getting](https://hydra.nixos.org/build/260116637#tabs-buildsteps) hash mismatches:
```
error: hash mismatch in fixed-output derivation '/nix/store/s0y3w010hs8jm2lgfnm2j6h9x2dk9v0i-source.drv':
         specified: sha256-LZwAMLvQ+X6xkvnL+7LA/UmwDBGgapUtFHNJuV04F+Y=
            got:    sha256-Vl/m9W2zJBnM9FJgCp7oIG8cj0eHQ2PXjh8aVRbEnDY=
```
