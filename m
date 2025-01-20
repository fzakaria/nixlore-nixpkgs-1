From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Mon, 20 Jan 2025 23:43:36 +0000
Message-ID: <375220.c2603368769@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-2603368769
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
       > unpacking source archive /nix/store/g28bwkv4y7kbfavja6fgkya9svz6xwn0-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/6za6lwc8j1asn1pnww4gpq879z4laka2-no_exe_extension_for_unix.patch
       > patching file Makefile
       > applying patch /nix/store/wjrmm1xgjk6irwf3g1ws2sq8f3pkpbaj-configure_for_64_bit_system.patch
       > patching file config.h
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/iv1k5wr7hbxm51qmdn6l2inq7rd2vfhk-bash-5.2p37/bin/bash
       > gcc -O3 -Wall -ansi -fomit-frame-pointer -DPRESETS -DBMPTST -o bmptst bmpbit.c
       > /nix/store/iv1k5wr7hbxm51qmdn6l2inq7rd2vfhk-bash-5.2p37/bin/bash: line 1: gcc: command not found
```
