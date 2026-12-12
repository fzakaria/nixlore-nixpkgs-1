From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: keep nanopb_generator.py a Python script
Date: Sat, 12 Dec 2026 18:13:10 +0000
Message-ID: <599542.c7657194892@nixpkgs.nixlore.dev>
In-Reply-To: <599542@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#issuecomment-7657194892
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599542 --tests`
Commit: `7afcabb84c2aa2b1ec4553d2e90e8ce60461703d`

---
### `x86_64-linux`

  ❌ 27 packages failed to build:

- criterion.tests.pkg-config
- criterion
- criterion.tests.version
- nanopb
- nanopb.tests.message-with-annotations (nanopbMalloc.tests.message-with-annotations)
- nanopb.tests.message-with-options (nanopbMalloc.tests.message-with-options)
- nanopb.tests.simple-proto2 (nanopbMalloc.tests.simple-proto2)
- nanopb.tests.simple-proto3 (nanopbMalloc.tests.simple-proto3)
- nanopbMalloc
- neuropil
- hyperhdr
- chiaki
- or-tools
- openroad
- python314Packages.ortools
- python314Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- chiaki-ng
- slothy
- ubridge
- python313Packages.ortools
- python313Packages.slothy
- librelane
- siril
- ubridge.tests.nixos

---

Error logs: `x86_64-linux`

criterion.tests.pkg-config
<pre>checking pkg-config module criterion in /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev
✅ pkg-config module criterion exists and has version 2.5.0</pre>

criterion
<pre>Installing /build/source/include/criterion/internal/assert/stream.h to /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/include/criterion/internal/assert
Installing /build/source/include/criterion/internal/assert/tag.h to /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/include/criterion/internal/assert
Installing /build/source/include/criterion/internal/assert/tostr.h to /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/include/criterion/internal/assert
Installing /build/source/include/criterion/internal/assert/types.h to /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/include/criterion/internal/assert
Installing /build/source/build/meson-private/criterion.pc to /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib/pkgconfig
Installing symlink pointing to libcriterion.so.4.0.0 to /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib/libcriterion.so.4
Installing symlink pointing to libcriterion.so.4 to /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib/libcriterion.so
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Moving /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib/pkgconfig to /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/lib/pkgconfig
Patching &#x27;/nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/lib/pkgconfig/criterion.pc&#x27; includedir to output /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev
checking for references to /build/ in /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev...
patching script interpreter paths in /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev
stripping (with command strip and flags -S -p) in /nix/store/2pbqa878w7ij52lx5g5v4lcawxdxa5gp-criterion-2.5.0-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0
shrinking /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib/libcriterion.so.4.0.0
checking for references to /build/ in /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0...
patching script interpreter paths in /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0
stripping (with command strip and flags -S -p) in /nix/store/xp609a72r1drxjz9mz6x8rm1b04dlkan-criterion-2.5.0/lib</pre>

criterion.tests.version
<pre>/nix/store/hdknsy8sywgzxmd8m40hpaqf5j3yik1h-version-tester-2.5.0/bin/version-tester --version returned a non-zero exit code.
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: {{storeDir}}/bin/version-tester: Permission denied</pre>

nanopb
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/2mn0sjd19sg3gy3d4qywdz45gjjzpsz2-nanopb-0.4.9.1
checking for references to /build/ in /nix/store/2mn0sjd19sg3gy3d4qywdz45gjjzpsz2-nanopb-0.4.9.1...
patching script interpreter paths in /nix/store/2mn0sjd19sg3gy3d4qywdz45gjjzpsz2-nanopb-0.4.9.1</pre>

nanopb.tests.message-with-annotations
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n0nfgwwc9d42ganirf4q98nqcviwh0jn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/apyrw5dp36gcrym4hr314179yvcgnni1-nanopb-test-message-with-annotations
checking for references to /build/ in /nix/store/apyrw5dp36gcrym4hr314179yvcgnni1-nanopb-test-message-with-annotations...
patching script interpreter paths in /nix/store/apyrw5dp36gcrym4hr314179yvcgnni1-nanopb-test-message-with-annotations</pre>

nanopb.tests.message-with-options
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/k0mmqkbbj00i4gcvkg4rzdaqhncl47a5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/5bxp0bi9kpiwrcqkx18xw9kdlg0lnqy2-nanopb-test-message-with-options
checking for references to /build/ in /nix/store/5bxp0bi9kpiwrcqkx18xw9kdlg0lnqy2-nanopb-test-message-with-options...
patching script interpreter paths in /nix/store/5bxp0bi9kpiwrcqkx18xw9kdlg0lnqy2-nanopb-test-message-with-options</pre>

nanopb.tests.simple-proto2
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s21gjfp7qjvviggjps0nl1n3pcfyflqi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/91p1y37n1bair0n1xy6ch4n9hmvfakw3-nanopb-test-simple-proto2
checking for references to /build/ in /nix/store/91p1y37n1bair0n1xy6ch4n9hmvfakw3-nanopb-test-simple-proto2...
patching script interpreter paths in /nix/store/91p1y37n1bair0n1xy6ch4n9hmvfakw3-nanopb-test-simple-proto2</pre>

nanopb.tests.simple-proto3
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4ci2pdg1n0h2nhf0npn7pi3c3m6x2azx-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/zwza0n2km94k85kcpsy36bpkvh7jini9-nanopb-test-simple-proto3
checking for references to /build/ in /nix/store/zwza0n2km94k85kcpsy36bpkvh7jini9-nanopb-test-simple-proto3...
patching script interpreter paths in /nix/store/zwza0n2km94k85kcpsy36bpkvh7jini9-nanopb-test-simple-proto3</pre>

nanopbMalloc
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/zbad39n4xwqhanlgsigj8vg7fl7j9jqy-nanopb-0.4.9.1
checking for references to /build/ in /nix/store/zbad39n4xwqhanlgsigj8vg7fl7j9jqy-nanopb-0.4.9.1...
patching script interpreter paths in /nix/store/zbad39n4xwqhanlgsigj8vg7fl7j9jqy-nanopb-0.4.9.1</pre>

neuropil
<pre>shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_privacy_relay
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_identity
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_search_nlnet
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_identity_showcase
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_file_receiver
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_receiver_lb
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_sender
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_controller
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_cloud
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_node
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_receiver
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_receiver_cb
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_search_node
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_vpn
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_hydra
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_http_node
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/bin/neuropil_test
shrinking /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2/lib/libneuropil.so.1.0.2
checking for references to /build/ in /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2...
patching script interpreter paths in /nix/store/pz8hq0qjk1kvgcjk43dg431cr3q8940j-neuropil-1.0.2</pre>

hyperhdr
<pre>shrinking /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libsystray-widget.so
shrinking /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libsqlite3.so
shrinking /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libutils-zstd.so
checking for references to /build/ in /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0...
patching script interpreter paths in /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0
stripping (with command strip and flags -S -p) in /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/bin
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/bin/hyperhdr
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/bin/.hyperhdr-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libutils-image.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libsmart-pipewire.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libsystray-widget.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libutils-zstd.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libsmart-x11.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libutils-image.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/hyperhdr/libsqlite3.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libsystray-widget.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libsqlite3.so
autoFixElfFiles: using addDriverRunpath to fix /nix/store/zbw40pi3imz315rgkp1kydn9b1dwpss3-hyperhdr-22.0.0.0/lib/libutils-zstd.so
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>

chiaki
<pre>Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin/chiaki
-- Installing: /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/share/applications/chiaki.desktop
-- Installing: /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/share/icons/hicolor/512x512/apps/chiaki.png
-- Installing: /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/share/metainfo/re.chiaki.Chiaki.appdata.xml
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/sbin /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/libexec /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/Applications
wrapping /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin/chiaki
shrinking RPATHs of ELF executables and libraries in /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04
shrinking /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin/chiaki
shrinking /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin/.chiaki-wrapped
checking for references to /build/ in /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04...
patching script interpreter paths in /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04
stripping (with command strip and flags -S -p) in /nix/store/yxc0kfdcr5vsjnqqq5qhf47x2ms48ym7-chiaki-2.2.0-unstable-2026-01-04/bin
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>

or-tools
<pre>shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/linear_solver/python/model_builder_helper.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/linear_solver/_pywraplp.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/algorithms/python/knapsack_solver.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/constraint_solver/_pywrapcp.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/set_cover/python/set_cover.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/scheduling/python/rcpsp.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/util/python/sorted_interval_list.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/util/python/pybind_solve_interrupter_testing.cpython-314-x86_64-linux-gnu.so
shrinking /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib/python3.14/site-packages/ortools/util/python/pybind_solve_interrupter.cpython-314-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python...
patching script interpreter paths in /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python
stripping (with command strip and flags -S -p) in /nix/store/pbg2k023zlmdr4b09afpgcqsp77a2ya1-or-tools-9.15-python/lib
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }</pre>

openroad
<pre>wrapping /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/sta
shrinking RPATHs of ELF executables and libraries in /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4
shrinking /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/openroad
shrinking /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/.openroad-wrapped
shrinking /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/.sta-wrapped
shrinking /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/sta
checking for references to /build/ in /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4...
patching script interpreter paths in /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4
stripping (with command strip and flags -S -p) in /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/lib /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 26Q4 in the output of the command /nix/store/a8i17a6a9wmkg4cjlp3kdly8vdjk610x-openroad-26Q4/bin/openroad -version
26Q4
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no installcheck target in Makefile, doing nothing
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>

python314Packages.ortools
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rrh8xi2lpkd60fi3d80p6nwj8l0fr6p1-python3.14-ortools-9.15
checking for references to /build/ in /nix/store/rrh8xi2lpkd60fi3d80p6nwj8l0fr6p1-python3.14-ortools-9.15...
patching script interpreter paths in /nix/store/rrh8xi2lpkd60fi3d80p6nwj8l0fr6p1-python3.14-ortools-9.15
stripping (with command strip and flags -S -p) in /nix/store/rrh8xi2lpkd60fi3d80p6nwj8l0fr6p1-python3.14-ortools-9.15/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ortools ortools.sat.python.cp_model</pre>

python314Packages.slothy
<pre>Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/pbxaxg6hlhw87kirkzcjp80va8n5rc6m-python3.14-slothy-0.2.2/bin/slothy-cli&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
* Example: aarch64_simple0_a55...
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slothy
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase</pre>

scipopt-gcg
<pre>-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/include/graph/rowgraph.h
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/include/graph/rowgraph_def.h
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/include/graph/weights.h
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/share/licenses/gcg/LICENSE
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/bin/gcg
-- Set non-toolchain portion of runtime path of &quot;/nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/bin/gcg&quot; to &quot;/nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1//nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib&quot;
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/libgcg.so.4.0.1.0
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/libgcg.so.4.0
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/libgcg.so
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/cmake/gcg/gcg-targets.cmake
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/cmake/gcg/gcg-targets-release.cmake
-- Installing: /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/cmake/gcg/gcg-config.cmake
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1
shrinking /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib/libgcg.so.4.0.1.0
shrinking /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/bin/gcg
checking for references to /build/ in /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1...
patching script interpreter paths in /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1
stripping (with command strip and flags -S -p) in /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/lib /nix/store/v738a9g7kgmy13s3y72z57x76mm50sma-scipopt-gcg-4.0.1/bin</pre>

scipopt-scip
<pre>-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/libscip.so.10.0.3
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/libscip.so.10.0
-- Set non-toolchain portion of runtime path of &quot;/nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/libscip.so.10.0.3&quot; to &quot;/nix/store/4lixkfjhgxz1cjb359wpvwvyqs9a3hb6-blas-3/lib&quot;
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/libscip.so
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/share/licenses/scip/LICENSE
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/share/licenses/scip/tclique/LICENSE
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/scip-targets.cmake
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/scip-targets-release.cmake
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/scip-config.cmake
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/scip-config-version.cmake
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/FindGMP.cmake
-- Installing: /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/cmake/scip/FindMPFR.cmake
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3
shrinking /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/bin/scip
shrinking /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib/libscip.so.10.0.3
checking for references to /build/ in /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3...
patching script interpreter paths in /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3
stripping (with command strip and flags -S -p) in /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/lib /nix/store/sc8mfh0l5paz50dhq6h0fzg98d3w1asm-scipopt-scip-10.0.3/bin</pre>

scipopt-ug
<pre>[  2%] Building CXX object CMakeFiles/fscip.dir/src/ug/uggithash.cpp.o
[  3%] Linking CXX executable bin/parascip
[  4%] Linking CXX executable bin/fscip
[ 50%] Built target fscip
[100%] Built target parascip
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/parascip
-- Set non-toolchain portion of runtime path of &quot;/nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/parascip&quot; to &quot;/nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/lib&quot;
-- Installing: /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/fscip
-- Set non-toolchain portion of runtime path of &quot;/nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/fscip&quot; to &quot;/nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/lib&quot;
-- Installing: /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/share/licenses/ug/COPYING
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1
shrinking /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/fscip
shrinking /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin/parascip
checking for references to /build/ in /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1...
patching script interpreter paths in /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1
stripping (with command strip and flags -S -p) in /nix/store/40l85cxg0y546pd5jps53j6i78kppxwl-scipopt-ug-1.0.1/bin</pre>

chiaki-ng
<pre>Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/sbin /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/libexec /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/Applications
wrapping /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin/chiaki
wrapping /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin/chiaki-cli
shrinking RPATHs of ELF executables and libraries in /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1
shrinking /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin/.chiaki-wrapped
shrinking /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin/.chiaki-cli-wrapped
shrinking /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/lib/libcpp-steam-tools.so
checking for references to /build/ in /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1...
patching script interpreter paths in /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1
stripping (with command strip and flags -S -p) in /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/lib /nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin
Rewriting #! /nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash -e to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/cp0zfzxqv66mncgbaq4smb83c04chbpb-chiaki-ng-1.10.1/bin/psn-account-id&#x27;...
Rewriting #! /nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash -e to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>

slothy
<pre>checking for references to /build/ in /nix/store/94fijl4is1xxxv2758bnl72npc8rhspf-python3.14-slothy-0.2.2...
patching script interpreter paths in /nix/store/94fijl4is1xxxv2758bnl72npc8rhspf-python3.14-slothy-0.2.2
stripping (with command strip and flags -S -p) in /nix/store/94fijl4is1xxxv2758bnl72npc8rhspf-python3.14-slothy-0.2.2/lib /nix/store/94fijl4is1xxxv2758bnl72npc8rhspf-python3.14-slothy-0.2.2/bin
Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/94fijl4is1xxxv2758bnl72npc8rhspf-python3.14-slothy-0.2.2/bin/slothy-cli&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
* Example: aarch64_simple0_a55...
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slothy</pre>

ubridge
<pre>Source NIO listener thread for bridge0 has started
Destination NIO listener thread for bridge0 has started
[====] Synthesis: Tested: 14 | Passing: 14 | Failing: 0 | Crashing: 0
checkPhase completed in 37 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3
shrinking /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3/bin/ubridge
checking for references to /build/ in /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3...
patching script interpreter paths in /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3
stripping (with command strip and flags -S -p) in /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 1.3.3 in the output of the command /nix/store/knnfiwwjyqwr080pxf92rh3gw8h4spy7-ubridge-1.3.3/bin/ubridge -v
ubridge version 1.3.3
Finished versionCheckPhase
no installcheck target in Makefile, doing nothing</pre>

python313Packages.ortools
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/w5mx8sbisgxbqiq1n3kmskw4z137ibds-python3.13-ortools-9.15
checking for references to /build/ in /nix/store/w5mx8sbisgxbqiq1n3kmskw4z137ibds-python3.13-ortools-9.15...
patching script interpreter paths in /nix/store/w5mx8sbisgxbqiq1n3kmskw4z137ibds-python3.13-ortools-9.15
stripping (with command strip and flags -S -p) in /nix/store/w5mx8sbisgxbqiq1n3kmskw4z137ibds-python3.13-ortools-9.15/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ortools ortools.sat.python.cp_model</pre>

python313Packages.slothy
<pre>Rewriting #!/nix/store/d9813i38ci56mx35701n6yhq5v19q2gz-python3-3.13.18/bin/python3.13 to #!/nix/store/d9813i38ci56mx35701n6yhq5v19q2gz-python3-3.13.18
wrapping `/nix/store/q9w1s0grhjk5mxyw9sskkqqjf2cmfbax-python3.13-slothy-0.2.2/bin/slothy-cli&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
* Example: aarch64_simple0_a55...
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slothy
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase</pre>

librelane
<pre>Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/h62zdks3lv05ywmlqh3skps78zrnhb8v-librelane-3.0.17/bin/librelane.config&#x27;...
Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/h62zdks3lv05ywmlqh3skps78zrnhb8v-librelane-3.0.17/bin/librelane.state&#x27;...
Rewriting #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 to #!/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10
wrapping `/nix/store/h62zdks3lv05ywmlqh3skps78zrnhb8v-librelane-3.0.17/bin/librelane.help&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase</pre>

siril
<pre>	/var/cache/fontconfig
	/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/.cache/fontconfig
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>

ubridge.tests.nixos
<pre>[68.91s] machine: must succeed: curl -sSfL -u user:password https://localhost:3080/v2/version
[69.28s] machine: (finished: must succeed: curl -sSfL -u user:password https://localhost:3080/v2/version, in 0.37 seconds)
[69.28s] (finished: subtest: server is listening, in 0.37 seconds)
[69.28s] subtest: create dummy project
[69.28s] machine: must succeed: curl -sSfL -u user:password https://localhost:3080/v2/projects -d @/nix/store/044skpgqwi678iwlc3dl0vicwqzj5i0w-createProject.json
[69.56s] machine: (finished: must succeed: curl -sSfL -u user:password https://localhost:3080/v2/projects -d @/nix/store/044skpgqwi678iwlc3dl0vicwqzj5i0w-createProject.json, in 0.28 seconds)
[69.56s] (finished: subtest: create dummy project, in 0.28 seconds)
[69.56s] subtest: logging works
[69.56s] machine: waiting for file &#x27;/var/log/gns3/server.log&#x27;
[69.61s] machine: (finished: waiting for file &#x27;/var/log/gns3/server.log&#x27;, in 0.05 seconds)
[69.61s] (finished: subtest: logging works, in 0.05 seconds)
[69.61s] (finished: run the VM test script, in 69.60 seconds)
[69.78s] test script finished in 69.76s
[69.78s] cleanup
[69.79s] kill QemuMachine (pid 46)
machine # qemu-system-x86_64: terminating on signal 15 from pid 46 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
machine # [2026-12-12T17:20:14Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-12T17:20:14Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-12T17:20:14Z INFO  virtiofsd] Client disconnected, shutting down
[70.39s] (finished: cleanup, in 0.61 seconds)</pre>
