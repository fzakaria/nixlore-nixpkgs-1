From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [24.05] Build failure: ffmpeg_7-full
Date: Sat, 17 Aug 2024 11:34:31 +0000
Message-ID: <335351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335351
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ffmpeg_7-full on `aarch64-darwin`.

### Build log

```
CC      tests/checkasm/v210dec.o
1 warning generated.
CC      tests/checkasm/v210enc.o
CC      tests/checkasm/vc1dsp.o
CC      tests/checkasm/vf_blend.o
CC      tests/checkasm/vf_bwdif.o
CC      tests/checkasm/vf_colorspace.o
CC      tests/checkasm/vf_convolution.o
CC      tests/checkasm/vf_eq.o
18 warnings generated.
CC      tests/checkasm/vf_gblur.o
CC      tests/checkasm/vf_hflip.o
CC      tests/checkasm/vf_nlmeans.o
CC      tests/checkasm/vf_threshold.o
CC      tests/checkasm/videodsp.o
CC      tests/checkasm/vorbisdsp.o
CC      tests/checkasm/vp8dsp.o
CC      tests/checkasm/vp9dsp.o
CC      tests/checkasm/vvc_mc.o
AR      libavdevice/libavdevice.a
AR      libpostproc/libpostproc.a
CC      tests/api/api-threadmessage-test.o
CC      tests/api/api-flac-test.o
CC      tests/api/api-seek-test.o
HOSTCC  tests/audiogen.o
HOSTCC  tests/videogen.o
COPY    tests/data/filtergraphs/anequalizer
COPY    tests/data/filtergraphs/firequalizer
COPY    tests/data/filtergraphs/compand
COPY    tests/data/filtergraphs/channelmap_one_int
GEN     tests/data/hls-list.m3u8
GEN     tests/data/hls-list-append.m3u8
COPY    tests/data/filtergraphs/channelmap_one_str
COPY    tests/data/filtergraphs/overlay
COPY    tests/data/filtergraphs/overlay_rgb
make: *** [tests/fate/filter-audio.mak:209: tests/data/hls-list.m3u8] Error 134
make: *** Waiting for unfinished jobs....
make: *** [tests/fate/filter-audio.mak:219: tests/data/hls-list-append.m3u8] Error 134
```

### Additional context

This is an issue something to with ffmpeg internals with nix on `aarch64-darwin`.

### Notify maintainers

@Atemu, @arthsmn @jopejoe1 

### Metadata

```console
warning: ignoring untrusted substituter 'https://nix-community.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335351
