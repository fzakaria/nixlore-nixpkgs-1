From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision-unwrapped: 0-unstable-2024-09-09 -> 0-unstable-2024-09-21
Date: Sat, 21 Sep 2024 20:45:14 +0000
Message-ID: <343561.c2365314789@nixpkgs.nixlore.dev>
In-Reply-To: <343561@nixpkgs.nixlore.dev>
References: <343561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343561#issuecomment-2365314789
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things of possible concern that might need to be fixed in the future (both while building opencomposite, and not exclusive to this release):

```
/home/gavin/.local/share/envision/opencomposite/libs/openxr-sdk/src/common/platform_utils.hpp:73:55: note: ‘#pragma message: Warning:  Falling back to non-secure getenv for environmentallookups!  Consider updating to a different libc.’
   73 |     "lookups!  Consider updating to a different libc.")

```

```
/nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: warning: CMakeFiles/OCOVR.dir/OpenOVR/Misc/resources_linux.s.o: missing .note.GNU-stack section implies executable stack
/nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
```
