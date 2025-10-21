From: "tbudd" <tbudd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tome4
Date: Tue, 21 Oct 2025 14:47:10 +0000
Message-ID: <368887.c3427082647@nixpkgs.nixlore.dev>
In-Reply-To: <368887@nixpkgs.nixlore.dev>
References: <368887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368887#issuecomment-3427082647
X-GitHub-Login: tbudd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tome4 is still failing to build. Per...
error: Cannot build '/nix/store/aa8yi77j7kkq8c18wfhqzarjir7glidi-tome4-1.7.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/02vjx942digk6b3kiyr1x645s64jnkdj-tome4-1.7.6
       Last 25 log lines:
       > Generating build/lpeg.make...
       > Generating build/luaprofiler.make...
       > Generating build/tcodimport.make...
       > Generating build/expatstatic.make...
       > Generating build/lxp.make...
       > Generating build/luamd5.make...
       > Generating build/luazlib.make...
       > Generating build/luabitop.make...
       > Generating build/te4-bzip.make...
       > Generating build/te4-wfc.make...
       > Generating build/utf8proc.make...
       > Done.
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash config=release
       > ==== Building physfs (release) ====
       > Creating ../bin/Release
       > Creating ../obj/Release/physfs
       > physfs_unicode.c
       > physfs.c
       > ../src/physfs/physfs.c:76:5: error: initialization of 'const PHYSFS_ArchiveInfo *' from incompatible pointer type 'const PHYSFS_Archiver *' [-Wincompatible-pointer-types]
       >    76 |     &__PHYSFS_Archiver_BIND_PHYSFS,
       >       |     ^
       > ../src/physfs/physfs.c:76:5: note: (near initialization for 'supported_types[0]')
       > make[1]: *** [physfs.make:159: ../obj/Release/physfs/physfs.o] Error 1
       > make: *** [Makefile:21: physfs] Error 2
