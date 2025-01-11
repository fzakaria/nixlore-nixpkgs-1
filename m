From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove explicit nvimRequireCheck
Date: Sat, 11 Jan 2025 17:14:32 +0000
Message-ID: <367801.c2585345929@nixpkgs.nixlore.dev>
In-Reply-To: <367801@nixpkgs.nixlore.dev>
References: <367801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367801#issuecomment-2585345929
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aider-nvim dependency failing on darwin: 

```bash
vvenc> Running phase: fixupPhase
vvenc> Moving /nix/store/s3m2alqkjgan2hfrb2z9xkb1zywy9flm-vvenc-1.13.0-lib/lib/pkgconfig to /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev/lib/pkgconfig
vvenc> Moving /nix/store/s3m2alqkjgan2hfrb2z9xkb1zywy9flm-vvenc-1.13.0-lib/lib/cmake to /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev/lib/cmake
vvenc> Patching '/nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev/lib/pkgconfig/libvvenc.pc' includedir to output /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev
vvenc> checking for references to /private/tmp/nix-build-vvenc-1.13.0.drv-0/ in /nix/store/6syzpsljvr3x13b239776xnm3l40a5lc-vvenc-1.13.0...
vvenc> patching script interpreter paths in /nix/store/6syzpsljvr3x13b239776xnm3l40a5lc-vvenc-1.13.0
vvenc> stripping (with command strip and flags -S) in  /nix/store/6syzpsljvr3x13b239776xnm3l40a5lc-vvenc-1.13.0/bin
vvenc> checking for references to /private/tmp/nix-build-vvenc-1.13.0.drv-0/ in /nix/store/s3m2alqkjgan2hfrb2z9xkb1zywy9flm-vvenc-1.13.0-lib...
vvenc> patching script interpreter paths in /nix/store/s3m2alqkjgan2hfrb2z9xkb1zywy9flm-vvenc-1.13.0-lib
vvenc> stripping (with command strip and flags -S) in  /nix/store/s3m2alqkjgan2hfrb2z9xkb1zywy9flm-vvenc-1.13.0-lib/lib
vvenc> checking for references to /private/tmp/nix-build-vvenc-1.13.0.drv-0/ in /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev...
vvenc> patching script interpreter paths in /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev
vvenc> stripping (with command strip and flags -S) in  /nix/store/5s3009rvkqlkn801hq8hw6jykfh0cr14-vvenc-1.13.0-dev/lib
error: cycle detected in build of '/nix/store/cvsa1c75253sassaqb8dv0mx7sq0gnnp-vvenc-1.13.0.drv' in the references of output 'lib' from output 'out'
