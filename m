From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Enable profiler on more platforms
Date: Thu, 19 Sep 2024 16:12:03 +0000
Message-ID: <314832.c2361443606@nixpkgs.nixlore.dev>
In-Reply-To: <314832@nixpkgs.nixlore.dev>
References: <314832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314832#issuecomment-2361443606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New errors

```
Compiling profiler_builtins v0.0.0 (/private/tmp/nix-build-rustc-1.80.1.drv-0/rustc-1.80.1-src/library/profiler_builtins)
The following warnings were emitted during compilation:

warning: profiler_builtins@0.0.0: clang-16: warning: argument unused during compilation: '-mmacos-version-min=11.0' [-Wunused-command-line-argument]
warning: profiler_builtins@0.0.0: clang-16: warning: argument unused during compilation: '-arch arm64' [-Wunused-command-line-argument]
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:24:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/errno.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/errno.h:72:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/cdefs.h:828:2: error: Unsupported architecture
warning: profiler_builtins@0.0.0: #error Unsupported architecture
warning: profiler_builtins@0.0.0:  ^
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:25:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/fcntl.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/fcntl.h:78:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:33:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/machine/_types.h:36:2: error: architecture not supported
warning: profiler_builtins@0.0.0: #error architecture not supported
warning: profiler_builtins@0.0.0:  ^
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:25:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/fcntl.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/fcntl.h:78:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:55:9: error: unknown type name '__int64_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int64_t       __darwin_blkcnt_t;      /* total blocks */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:56:9: error: unknown type name '__int32_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int32_t       __darwin_blksize_t;     /* preferred block size */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:57:9: error: unknown type name '__int32_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int32_t       __darwin_dev_t;         /* dev_t */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:60:9: error: unknown type name '__uint32_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint32_t      __darwin_gid_t;         /* [???] process and group IDs */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:61:9: error: unknown type name '__uint32_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint32_t      __darwin_id_t;          /* [XSI] pid_t, uid_t, or gid_t*/
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:62:9: error: unknown type name '__uint64_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint64_t      __darwin_ino64_t;       /* [???] Used for 64 bit inodes */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:68:9: error: unknown type name '__darwin_natural_t'
warning: profiler_builtins@0.0.0: typedef __darwin_natural_t __darwin_mach_port_name_t; /* Used by mach */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:70:9: error: unknown type name '__uint16_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint16_t      __darwin_mode_t;        /* [???] Some file attributes */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:71:9: error: unknown type name '__int64_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int64_t       __darwin_off_t;         /* [???] Used for file sizes */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:72:9: error: unknown type name '__int32_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int32_t       __darwin_pid_t;         /* [???] process and group IDs */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:73:9: error: unknown type name '__uint32_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint32_t      __darwin_sigset_t;      /* [???] signal set */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:74:9: error: unknown type name '__int32_t'; did you mean '__int>
warning: profiler_builtins@0.0.0: typedef __int32_t       __darwin_suseconds_t;   /* [???] microseconds */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__int128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:75:9: error: unknown type name '__uint32_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint32_t      __darwin_uid_t;         /* [???] user IDs */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types.h:76:9: error: unknown type name '__uint32_t'; did you mean '__ui>
warning: profiler_builtins@0.0.0: typedef __uint32_t      __darwin_useconds_t;    /* [???] microseconds */
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: note: '__uint128_t' declared here
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:25:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/fcntl.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/fcntl.h:83:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types/_size_t.h:31:9: error: unknown type name '__darwin_size_t'
warning: profiler_builtins@0.0.0: typedef __darwin_size_t        size_t;
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:25:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/fcntl.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/fcntl.h:358:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types/_timespec.h:31:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/machine/types.h:39:2: error: architecture not supported
warning: profiler_builtins@0.0.0: #error architecture not supported
warning: profiler_builtins@0.0.0:  ^
warning: profiler_builtins@0.0.0: In file included from ../../src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:25:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/fcntl.h:23:
warning: profiler_builtins@0.0.0: In file included from /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/fcntl.h:358:
warning: profiler_builtins@0.0.0: /nix/store/apgxk5abmyyc4b8xydd5ghf4fpb5shkl-libSystem-11.0.0/include/sys/_types/_timespec.h:35:2: error: unknown type name '__darwin_time_t'
warning: profiler_builtins@0.0.0:         __darwin_time_t tv_sec;
warning: profiler_builtins@0.0.0:         ^
warning: profiler_builtins@0.0.0: fatal error: too many errors emitted, stopping now [-ferror-limit=]
warning: profiler_builtins@0.0.0: 20 errors generated.

error: failed to run custom build command for `profiler_builtins v0.0.0 (/private/tmp/nix-build-rustc-1.80.1.drv-0/rustc-1.80.1-src/library/profiler_builtins)`
```
