From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pcloud
Date: Fri, 07 Feb 2025 20:35:23 +0000
Message-ID: <380176.c2644074270@nixpkgs.nixlore.dev>
In-Reply-To: <380176@nixpkgs.nixlore.dev>
References: <380176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380176#issuecomment-2644074270
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same error:

```
error: builder for '/nix/store/bw6068sz7pgb1dbgagnh7zavifl4kgnp-pcloud-1.14.9.drv' failed with exit code 1;
       last 25 log lines:
       > searching for dependencies of /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/resources/app/node_modules/ref/build/Release/binding.node
       >     libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > searching for dependencies of /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/resources/app/node_modules/ffi/build/Release/ffi_bindings.node
       >     libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > searching for dependencies of /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib.so
       >     libfuse.so.2 -> found: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib
       >     libudev.so.1 -> found: /nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib
       >     libz.so.1 -> found: /nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib
       >     libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib:/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib:/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib:/nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > searching for dependencies of /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/resources/app/app/libs/libpcloudcc_lib_dbg.so
       >     libfuse.so.2 -> found: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib
       >     libudev.so.1 -> found: /nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib
       >     libz.so.1 -> found: /nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib
       >     libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/arvxw5gj7nvls1r06pxk3z7ihfa0zyf0-fuse-2.9.9/lib:/nix/store/9xan7wh7ggxhgnlw8fhv89vab3bbcxa9-systemd-minimal-libs-257.2/lib:/nix/store/jb442jir0a2x7zsk0d63xb6rh8p280ai-zlib-1.3.1/lib:/nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib/../lib64:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > auto-patchelf: 0 dependencies could not be satisfied
       > ERROR: noBrokenSymlinks: the symlink /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/pcloud.png points to a missing target /nix/store/j51jhkmiy7g3lzl25df7m1qjqyyk7wff-pcloud-1.14.9/app/usr/share/icons/hicolor/512x512/apps/pcloud.png
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/bw6068sz7pgb1dbgagnh7zavifl4kgnp-pcloud-1.14.9.drv'.
```
