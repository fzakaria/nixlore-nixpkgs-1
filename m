From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Fri, 31 Jan 2025 09:33:54 +0000
Message-ID: <370750.c2626756059@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2626756059
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texliveSmall`: https://hydra.nixos.org/build/286976777/nixlog/1

```
ERROR: noBrokenSymlinks: the symlink /nix/store/843li574x4vndf3m2amia1ni6nj1gl6c-texlive-bin-2024-ps2eps/bin/ps2eps points to a missing target /nix/store/843li574x4vndf3m2amia1ni6nj1gl6c-texlive-bin-2024-ps2eps/share/texmf-dist/scripts/ps2eps/ps2eps.pl
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
