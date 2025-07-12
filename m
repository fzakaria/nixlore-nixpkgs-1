From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11: 11.0.26+4 -> 11.0.27+6
Date: Sat, 12 Jul 2025 08:45:36 +0000
Message-ID: <404095.c3064953526@nixpkgs.nixlore.dev>
In-Reply-To: <404095@nixpkgs.nixlore.dev>
References: <404095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404095#issuecomment-3064953526
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404095`
Commit: `34180c104a0a6450819de08858acbc718b39c971`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 9 packages failed to build:

- envoy
- jigasi
- libtensorflow (libtensorflow.python)
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- pomerium
- tests.pkg-config.defaultPkgConfigPackages.tensorflow

  :white_check_mark: 163 packages built:

- aeron
- aeron-cpp
- anytype
- anytype-heart
- apache-directory-server
- armitage
- atlassian-plugin-sdk
- bant
- bazel (bazel_6)
- bazel_5
- cassandra (cassandra_4)
- charles4
- conduktor
- corretto11
- corretto11.debug
- dafny
- eclair
- elasticsearch (elasticsearch7)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- fcitx5-mozc
- fcitx5-mozc-ut
- fiji
- gephi
- global-platform-pro
- gremlin-console
- gremlin-server
- hadoop (hadoop3, hadoop_3_4)
- hadoop_3_3
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- hdos
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- irpf
- janusgraph
- jdk11 (openjdk11)
- jdk11.debug (openjdk11.debug)
- jdk11_headless (openjdk11_headless)
- jdk11_headless.debug (openjdk11_headless.debug)
- jibri
- jogl
- jprofiler
- jre11_minimal
- keystore-explorer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- logstash (logstash7)
- logstash7-oss
- microsoft-identity-broker
- nf-test
- nifi
- pdfstudio2021
- perf_data_converter
- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perl540Packages.NetZooKeeper
- perl540Packages.NetZooKeeper.devdoc
- pig
- processing
- protege
- protege-distribution
- protoc-gen-js
- python312Packages.adb-enhanced
- python312Packages.adb-enhanced.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.skein
- python312Packages.skein.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.adb-enhanced
- python313Packages.adb-enhanced.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- python313Packages.skein
- python313Packages.skein.dist
- rundeck-cli
- soapui
- spark (spark3, spark_3_5)
- spark_3_4
- structorizer
- tensorflow-lite
- tests.pkgs-lib
- textidote
- verible
- veridian
- weka
- zkfuse
- zookeeper
- zookeeper_mt

---

Error logs: `x86_64-linux`

jigasi
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substituteStream() in derivation jigasi-1.1-311-g3de47d0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'usr/share/jigasi/jigasi.sh')
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0
checking for references to /build/ in /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0...
patching script interpreter paths in /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0
/nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/share/jigasi/collect-dump-logs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/share/jigasi/graceful_shutdown.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/share/jigasi/jigasi.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/etc/init.d/jigasi: interpreter directive changed from "#! /bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-java.so points to a missing target: /nix/store/q0bzvwv0xyn7a8x0ymx34r6yc8lx78dn-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-0.5.1.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

libtensorflow
<pre> 1714 |       PyArray_RegisterDataType(&CustomFloatTypeDescriptor<T>::npy_descr);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                |
      |                                PyArray_Descr*
./tensorflow/tsl/python/lib/core/custom_float.h: In instantiation of 'bool tsl::custom_float_internal::RegisterNumpyDtype(PyObject*, bool*) [with T = tsl::float8_internal::float8_e4m3b11; PyObject = _object]':
tensorflow/tsl/python/lib/core/bfloat16.cc:99:65:   required from here
./tensorflow/tsl/python/lib/core/custom_float.h:1671:30: error: 'PyArray_TypeNumFromName' was not declared in this scope; did you mean 'PyArray_SimpleNewFromData'?
 1671 |       PyArray_TypeNumFromName(const_cast<char*>(TypeDescriptor<T>::kTypeName));
      |       ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |       PyArray_SimpleNewFromData
./tensorflow/tsl/python/lib/core/custom_float.h:1714:32: error: cannot convert 'PyArray_Descr*' to 'PyArray_DescrProto*' in argument passing
 1714 |       PyArray_RegisterDataType(&CustomFloatTypeDescriptor<T>::npy_descr);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                |
      |                                PyArray_Descr*
INFO: Elapsed time: 2551.989s, Critical Path: 473.82s
INFO: 9399 processes: 1040 internal, 8359 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
</pre>
