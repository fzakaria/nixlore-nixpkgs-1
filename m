From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: cannot open shared library libasound_module_pcm_pulse.so
Date: Wed, 05 Feb 2025 22:45:36 +0000
Message-ID: <379711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379711
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

no audio in discord: this is what I see when starting from console
```
❯ vesktop                             
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.250802:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.250834:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such device or address
[85268:0205/143547.285422:ERROR:ffmpeg_common.cc(970)] Unsupported pixel format: -1
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.290577:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.290606:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such device or address
[85190:0205/143550.446552:ERROR:wayland_event_watcher.cc(47)] libwayland: warning: queue 0x3fc40085b140 destroyed while proxies still attached:

[85190:0205/143550.446606:ERROR:wayland_event_watcher.cc(47)] libwayland:   wl_shm_pool#42 still attached
```

### Steps to reproduce

start vesktop

### Expected behaviour

be able to select my microphone

### Screenshots

_No response_

### Relevant log output

```console
❯ vesktop                             
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.250802:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.250834:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such device or address
[85268:0205/143547.285422:ERROR:ffmpeg_common.cc(970)] Unsupported pixel format: -1
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.290577:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/jxbb5gyb38h46nnx0w3x2z8ffj16pfmq-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
[85346:0205/143547.290606:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such device or address
[85190:0205/143550.446552:ERROR:wayland_event_watcher.cc(47)] libwayland: warning: queue 0x3fc40085b140 destroyed while proxies still attached:

[85190:0205/143550.446606:ERROR:wayland_event_watcher.cc(47)] libwayland:   wl_shm_pool#42 still attached
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250205.ceaea20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/ba8r6xg4l484q5dwklkaz7490fvcdq1c-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379711
