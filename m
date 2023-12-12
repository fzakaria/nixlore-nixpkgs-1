From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Tue, 12 Dec 2023 20:05:14 +0000
Message-ID: <262152.c1852724194@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1852724194
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
INFO: ToolchainResolution: Target platform @@local_config_platform//:host: Selected execution platform //:default_host_platform, type @@bazel_tools//tools/cpp:toolchain_type -> toolchain @@bazel_tools~cc_configure_extension~local_config_cc//:cc-compiler-darwin_arm64, type @@bazel_tools//tools/jdk:toolchain_type -> toolchain @@bazel_tools//tools/jdk:nonprebuilt_toolchain_java17, type @@bazel_tools//tools/jdk:runtime_toolchain_type -> toolchain @@rules_java~7.1.0~toolchains~local_jdk//:jdk
...
 (cd /private/tmp/nix-build-bazel-7.0.0.drv-3/bazel_eVl8TlHS/out/execroot/_main && \
  exec env - \
    PATH=/nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/bin
/nix/store/bg77k830j2z1xjslll7d31y55d3hnmip-unzip-6.0/bin
/nix/store/79yyc6yisbxkcpgavm2c756ysy5r3jbm-which-2.21/bin
/nix/store/pwhi3qhn5fi7m64hxyn2wkgy3b4l91zi-zip-3.0/bin
/nix/store/xd8i1lilimkhn4zcxyd3icddzb7r088z-cctools-port-973.0.1/bin
/nix/store/3fpl3hs6ii820yxp0rbafx5phnmj8ng7-clang-wrapper-16.0.6/bin
/nix/store/a5v30qll5i02vr9y97bk1rdx3mm6kvlm-clang-16.0.6/bin
/nix/store/h0fgpyxfav7ybnw5sdg8jpyv9f95x4w0-coreutils-9.3/bin
/nix/store/ydcx9rj4gf3dxm1kc0lx7l5d5vrjdwp2-cctools-binutils-darwin-wrapper-16.0.6-973.0.1/bin
/nix/store/vpnp0c420cjmx82g05jq3nm5skdrblvk-cctools-binutils-darwin-16.0.6-973.0.1/bin
/nix/store/k5xqpf63xm8m0v8m0bsb34w4w4l7yids-zulu17.44.53-ca-jdk-17.0.8.1/bin
/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin
/nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10/bin
/nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45/bin
/nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0/bin
/nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2/bin
/nix/store/98v0v3bwzgkcwsz4anjip62d2k3gz352-gnugrep-3.11/bin
/nix/store/zapwwg8vnc47j7ciyrd7hb7rhwfrrs5c-patch-2.7.6/bin
/nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9/bin
/nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35/bin
/nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13/bin
/nix/store/h0fgpyxfav7ybnw5sdg8jpyv9f95x4w0-coreutils-9.3/bin
/nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0/bin
/nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10/bin
/nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9/bin
/nix/store/98v0v3bwzgkcwsz4anjip62d2k3gz352-gnugrep-3.11/bin
/nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2/bin
/nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35/bin
/nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13/bin
/nix/store/dq6dsprg57r5wqlc4yzcnkbfxdhfcd3f-bzip2-1.0.8-bin/bin
/nix/store/6kxdgmbgwdq4y42r9qhgdky312v5d7x0-gnumake-4.4.1/bin
/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin
/nix/store/j34fimsig5s1zsf2f5dkw9a8sv5zpskg-patch-2.7.6/bin
/nix/store/96bznf6bjdghshgj3a2hm16gk3nngbcx-xz-5.4.4-bin/bin
/nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45/bin \
    PWD=/proc/self/cwd \
    ZERO_AR_DATE=1 \
  external/bazel_tools~cc_configure_extension~local_config_cc/cc_wrapper.sh @bazel-out/darwin_arm64-opt-exec-ST-fad1763555eb/bin/external/rules_java~7.1.0~toolchains~remote_java_tools/ijar_cc_binary-2.params)
# Configuration: ab192274ab21bdc5bb8e345e4cc8bd36536328aa117b8df888873da443d114d6
# Execution platform: //:default_host_platform
Undefined symbols for architecture arm64:
  "vtable for std::out_of_range", referenced from:
      std::out_of_range::out_of_range[abi:v160006](char const*) in libijar_cc_binary_main.lo(classfile.o)
...  
```
It looks like there's some instability around libcxx and apple sdk version that is going to be addressed in master (after 23.11 release, so ~now). But not exactly sure what goes wrong here
