From: "tomsrobots" <tomsrobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: x11-fonts gunzip: cannot execute: required file not found
Date: Mon, 09 Dec 2024 20:09:49 +0000
Message-ID: <355634.c2529341843@nixpkgs.nixlore.dev>
In-Reply-To: <355634@nixpkgs.nixlore.dev>
References: <355634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355634#issuecomment-2529341843
X-GitHub-Login: tomsrobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get build errors even when I set `fonts.fontDir.decompressFonts = false`:
```error: builder for '/nix/store/96cwlh3hjf41sfcv3y436421mnpmy4h3-X11-fonts.drv' failed with exit code 127;
       last 1 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 8: /nix/store/1asifj8an59343rdxq2d8gk6pipyn6a1-mkfontscale-1.2.3/bin/mkfontdir: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/96cwlh3hjf41sfcv3y436421mnpmy4h3-X11-fonts.drv'.
error: 1 dependencies of derivation '/nix/store/z7w283g385xzxrw8jl76ssls5307xvgy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dirmlcz2fk274pf5zq3y372165sd69aa-xserver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r0rywrr3csnwrqgwrgynphj377z0jv3c-nixos-system-cad-3-25.05.20241207.22c3f2c.drv' failed to build```
