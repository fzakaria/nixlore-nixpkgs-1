From: "humaidq" <humaidq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gridtracker: Crashes on launch (nw.js)
Date: Tue, 18 Mar 2025 09:28:07 +0000
Message-ID: <390904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390904
X-GitHub-Login: humaidq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When launching GridTracker, it crashes after the splash screen loads.

### Steps to reproduce

Launch GridTracker, should crash soon after launch.

### Expected behaviour

Shouldn't Crash

### Screenshots

_No response_

### Relevant log output

```console
[0318/132235.800484:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0318/132235.800946:ERROR:process_memory_range.cc(75)] read out of range
[0318/132235.800977:ERROR:process_memory_range.cc(75)] read out of range
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[48148:48148:0318/132236.300187:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.ScreenSaver.GetActive: object_path= /org/freedesktop/ScreenSaver: org.freedesktop.DBus.Error.NotSupported: This method is not part of the idle inhibition specification: https://specifications.freedesktop.org/idle-inhibit-spec/latest/
[48209:48209:0318/132237.122517:FATAL:canvas_performance_monitor.cc(174)] Check failed: false.
#0 0x7fc4cddef39e (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7fc4cdd495ac (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7fc4cdd4948d (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7fc4cdd32780 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713277f)
#4 0x7fc4cdd327de (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71327dd)
#5 0x7fc4cdd32213 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7fc4d17a3746 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xaba3745)
#7 0x7fc4cdd9d82f (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x719d82e)
#8 0x7fc4cdd9cf5c (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x719cf5b)
#9 0x7fc4cdd9d0e4 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x719d0e3)
#10 0x7fc4cddb07c5 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b07c4)
#11 0x7fc4cddb03eb (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#12 0x7fc4cddb0e15 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#13 0x7fc4cdd513fd (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71513fc)
#14 0x7fc4cddb11b0 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#15 0x7fc4cdd7899f (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#16 0x7fc4d3bf3b7e (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcff3b7d)
#17 0x7fc4cd24bc13 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664bc12)
#18 0x7fc4cd24ccff (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664ccfe)
#19 0x7fc4cd24a421 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664a420)
#20 0x7fc4cd24aa47 (/nix/store/5gjls1d4sw7nn45lqg1fajvd6i13g8vc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664aa46)
#21 0x7fc4c91ce2e6 ChromeMain
#22 0x7fc4c682a1fe __libc_start_call_main
Crash keys:
  "discardable-memory-free" = "4194304"
  "discardable-memory-allocated" = "4194304"
  "gpu-gl-renderer" = "ANGLE (Intel, Mesa Intel(R) UHD Graphics 620 (WHL GT2), OpenGL 4.6 (Core Profile) Mesa 24.2.8)"
  "gpu-gl-vendor" = "Google Inc. (Intel)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "24.2.8"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "view-count" = "2"
  "loaded-origin-0" = "chrome-extension://nffdfaeknkiidiafijgpgejbnambnmpe"
  "web-frame-count" = "2"
  "extension-1" = "nffdfaeknkiidiafijgpgejbnambnmpe"
  "num-extensions" = "1"
  "renderer_foreground" = "true"
  "v8_ro_space_firstpage_address" = "0x1d4900000000"
  "v8_isolate_address" = "0x558925f61000"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-b184655b,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "reentry_guard_tls_slot" = "unused"
  "switch-19" = "--user-data-dir=/home/humaid/.config/GridTracker"
  "switch-18" = "--variations-seed-version"
  "switch-17" = "--field-trial-handle=3,i,17555353894265722617,292833083383560824"
  "switch-16" = "--shared-files=v8_context_snapshot_data:100"
  "switch-15" = "--launch-time-ticks=22042041548"
  "switch-14" = "--time-ticks-at-unix-epoch=-1742267713860747"
  "switch-13" = "--renderer-client-id=5"
  "switch-12" = "--enable-main-frame-before-activation"
  "switch-11" = "--num-raster-threads=4"
  "switch-10" = "--lang=en-US"
  "switch-9" = "--no-zygote"
  "switch-8" = "--no-sandbox"
  "switch-7" = "--change-stack-guard-on-fork=enable"
  "switch-6" = "--extension-process"
  "switch-5" = "--nwjs"
  "switch-4" = "--nwapp-path=/nix/store/i12152p6iirjir8092hyz3k63r480pa6-gridtra"
  "switch-3" = "--user-data-dir=/home/humaid/.config/GridTracker"
  "switch-2" = "--enable-crash-reporter=,"
  "switch-1" = "--crashpad-handler-pid=48150"
  "num-switches" = "20"
  "osarch" = "x86_64"
  "pid" = "48209"
  "ptype" = "renderer"

[0318/132237.136797:ERROR:process_memory_range.cc(75)] read out of range
[0318/132237.136833:ERROR:process_memory_range.cc(75)] read out of range
```

### Additional context

This seems related to #305779, as the nw.js crash seems similar.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.20250316.a1185f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/2d1ahim48jhzg4bbm97mvjlb4p7fpan3-source`

### Notify maintainers


- GridTracker: @mattmelling 
- nw.js: @MikaelFangel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/390904
