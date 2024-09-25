From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: init at 0.9.5-alpha
Date: Wed, 25 Sep 2024 08:50:20 +0000
Message-ID: <343864.r2327605175@nixpkgs.nixlore.dev>
In-Reply-To: <343864@nixpkgs.nixlore.dev>
References: <343864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343864#pullrequestreview-2327605175
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on x86_64-linux:

```
almo> building '/nix/store/52jzd01f3lmpvldnx2gns0ipaszn64s2-almo-v0.9.5-alpha.drv'
almo> Running phase: unpackPhase
almo> unpacking source archive /nix/store/a4zrzc6svdf6cys9pp4bs7p9965ix7in-source
almo> source root is source
almo> Running phase: patchPhase
almo> Running phase: updateAutotoolsGnuConfigScriptsPhase
almo> Running phase: configurePhase
almo> no configure script, doing nothing
almo> Running phase: buildPhase
almo> rm -rf build
almo> rm -f almo.so
almo> bash scripts/setup.sh
almo> g++ -std=c++23 build/almo.cpp -o build/almo
almo> bash scripts/pybind.sh build/pyalmo.cpp almo.so
almo> /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: cannot find dynamic_lookup: No such file or directory
almo> collect2: error: ld returned 1 exit status
almo> ビルドエラー
almo> buildPhase completed in 1 minutes 38 seconds
almo> Running phase: installPhase
almo> cp: cannot stat 'almo.so': No such file or directory
```
