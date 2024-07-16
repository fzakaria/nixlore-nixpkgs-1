From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libidn2
Date: Tue, 16 Jul 2024 04:52:37 +0000
Message-ID: <315742.c2230017318@nixpkgs.nixlore.dev>
In-Reply-To: <315742@nixpkgs.nixlore.dev>
References: <315742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315742#issuecomment-2230017318
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this issue and would like to know what's causing it.
```bash
➜  nixpkgs git:(master) git rev-parse HEAD
70fbdac057270cdb0a2a2ba4d14f801417d4fc73
➜  nixpkgs git:(master) nix-build -A libidn2
/nix/store/xhvlsn3rjywq4924q0jxlsb4m7ln3hif-libidn2-2.3.7-bin
➜  nixpkgs git:(master) NIXPKGS_ALLOW_UNFREE=1 nix-build -A steam
these 5 derivations will be built:
  /nix/store/d19k729nyp2nr53jvn4dyyxl66pgjwni-libidn2-2.3.7.drv
  /nix/store/fxbpplhd3fail9lp5smrrawxy8spyplh-steam-usr-multi.drv
  /nix/store/xk2jp6wmw7jra5pxi39di5h0mgvfay80-steam-fhs.drv
  /nix/store/g5yk06d353ydsa0649x554p1a4cmmnbv-steam-bwrap.drv
  /nix/store/37zvc7bjxn97ygg00jpylhr7bwm1vl3x-steam.drv
building '/nix/store/d19k729nyp2nr53jvn4dyyxl66pgjwni-libidn2-2.3.7.drv'...
error: executing '/nix/store/jcpms6w7yps5w0h6al2h9wsgy4wimsac-bash-5.2p26/bin/bash': No such file or directory
error: builder for '/nix/store/d19k729nyp2nr53jvn4dyyxl66pgjwni-libidn2-2.3.7.drv' failed with exit code 1;
       last 1 log lines:
       > error: executing '/nix/store/jcpms6w7yps5w0h6al2h9wsgy4wimsac-bash-5.2p26/bin/bash': No such file or directory
       For full logs, run 'nix log /nix/store/d19k729nyp2nr53jvn4dyyxl66pgjwni-libidn2-2.3.7.drv'.
error: 1 dependencies of derivation '/nix/store/fxbpplhd3fail9lp5smrrawxy8spyplh-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xk2jp6wmw7jra5pxi39di5h0mgvfay80-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g5yk06d353ydsa0649x554p1a4cmmnbv-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37zvc7bjxn97ygg00jpylhr7bwm1vl3x-steam.drv' failed to build
```
