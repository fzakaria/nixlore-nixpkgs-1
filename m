From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: animeko
Date: Tue, 01 Jul 2025 15:18:29 +0000
Message-ID: <421530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421530
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A animeko

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301100956

### Relevant log output

```console
auto-patchelf: 15 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/misc/libxml_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing libtheoraenc.so.1 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libtheoradec.so.1 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/lw95094za2y7x67ny86ka1rswhnxv658-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@emaryn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421530
