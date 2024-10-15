From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sanjuuni
Date: Tue, 15 Oct 2024 08:01:59 +0000
Message-ID: <348724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348724
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `sanjuuni`

### Build log
```
this derivation will be built:
  /nix/store/mcky5q58k3l04hq3wm817g4k2jrnpq6c-sanjuuni-0.5.drv
building '/nix/store/mcky5q58k3l04hq3wm817g4k2jrnpq6c-sanjuuni-0.5.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/vcpmdaa2r5lvrjza2y8zij2xadjnkicp-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/sh"
configure flags: --prefix=/nix/store/2158fgamx7nlzmad7k9zdnqhnk3i3gqs-sanjuuni-0.5
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking whether C++ compiler accepts -std=c++17... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for libavformat/avformat.h... yes
checking for libavcodec/avcodec.h... yes
checking for libavdevice/avdevice.h... yes
checking for libavfilter/avfilter.h... yes
checking for libswscale/swscale.h... yes
checking for libswresample/swresample.h... yes
checking for zlib.h... yes
checking for Poco/Base64Encoder.h... yes
checking for Poco/Util/OptionProcessor.h... yes
checking for Poco/Net/HTTPServer.h... yes
checking for Poco/Net/HTTPSClientSession.h... yes
checking for Poco/Crypto/X509Certificate.h... yes
checking for CL/opencl.hpp... yes
checking for library containing pthread_create... none required
checking for library containing avcodec_find_decoder... -lavcodec
checking for library containing avdevice_register_all... -lavdevice
checking for library containing avfilter_version... -lavfilter
checking for library containing avformat_open_input... -lavformat
checking for library containing av_frame_alloc... -lavutil
checking for library containing sws_getContext... -lswscale
checking for library containing swr_alloc_set_opts... no
configure: error: Could not find libswresample library.
```
### Additional context

libswresample is part of ffmpeg.

### Notify maintainers

Just me @tomodachi94.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-1025-azure, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348724
