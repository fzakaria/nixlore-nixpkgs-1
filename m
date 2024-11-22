From: "Ben-Miller0" <Ben-Miller0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: avrlibc
Date: Fri, 22 Nov 2024 20:33:33 +0000
Message-ID: <357993.c2494749847@nixpkgs.nixlore.dev>
In-Reply-To: <357993@nixpkgs.nixlore.dev>
References: <357993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357993#issuecomment-2494749847
X-GitHub-Login: Ben-Miller0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what i get if i try doing what you say
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r8kvbay6x1d13zl93fgj18pgzyg5q0a4-avr-libc-2.2.1.tar.bz2
source root is avr-libc-2.2.1
setting SOURCE_DATE_EPOCH to timestamp 1721363985 of file avr-libc-2.2.1/avr-libc.spec
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/wawhvkwgzf4ylf9dnqrvrdg5blr3zdxw-avr-libc-2.2.1
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking if configuring for cross compile... no
configure: WARNING: 
configure: WARNING: AVR-LibC must be built using an avr cross-compiler.
configure: WARNING: Try configuring with:
configure: WARNING: "./configure --build=`./config.guess` --host=avr"
configure: WARNING: 
configure: error: aborting configure
```
