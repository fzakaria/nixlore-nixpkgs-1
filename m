From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 18:40:04 +0000
Message-ID: <265735.r1738684819@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#pullrequestreview-1738684819
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265735` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.doctr
- python310Packages.doctr.dist
- python310Packages.pypdfium2-bin
- python310Packages.pypdfium2-bin.dist
- python311Packages.doctr
- python311Packages.doctr.dist
- python311Packages.pypdfium2-bin
- python311Packages.pypdfium2-bin.dist

  4 packages built:

- python310Packages.mplcursors
- python310Packages.mplcursors.dist
- python311Packages.mplcursors
- python311Packages.mplcursors.dist
```
error: hash mismatch in fixed-output derivation '/nix/store/k84a5hkxr1cfabs922i5f8szkh553d4w-pdfium-linux-x64.tgz.drv':
         specified: sha256-d1tFlzJuh0q7gzwbVegPngxkiCdL/5kXZTOs/aXATlE=
            got:    sha256-aN7VSp+p7xuxcVn1uQuiIKqdV05El+WD3TWHmdq2gIU=
```
The build error might simply be a recompressed archive upstream? The suggestions below try to unpack the archive
