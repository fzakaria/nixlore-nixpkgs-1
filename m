From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogled-chromium: video is only a white background with sound
Date: Fri, 07 Feb 2025 03:07:01 +0000
Message-ID: <379983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379983
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

No video is properly playable after upgrading `ungoogled-chromium` to `132.0.6834.159`. They are all showing plain white screen for the whole time.

But the sound seems working properly.

### Steps to reproduce

1. Open any video in `ungoogled-chromium`, like [Big Buck Bunny](https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_640x360.m4v).
2. Boom! All videos only stay in white screen.

### Expected behaviour

The video should play normally.

### Screenshots

![Image](https://github.com/user-attachments/assets/2e0bd890-2192-4b51-aaee-1651abdb18d6)

### Relevant log output

```console
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
[7264:7264:0207/110101.995553:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.ScreenSaver.GetActive: object_path= /org/freedesktop/ScreenSaver: org.freedesktop.DBus.Error.NotSupported: This method is not part of the idle inhibition specification: https://specifications.freedesktop.org/idle-inhibit-spec/latest/
[7314:7314:0207/110102.003290:ERROR:wayland_surface_factory.cc(237)] '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
[7264:7264:0207/110105.570448:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.571339:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.572614:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.627969:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.628263:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.628485:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.716485:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.717035:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110105.717550:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7282:0207/110109.251414:ERROR:ev_root_ca_metadata.cc(162)] Failed to decode OID: 0
[7404:10:0207/110112.411002:ERROR:ffmpeg_common.cc(970)] Unsupported pixel format: -1
[7314:7314:0207/110112.448356:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.418262:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.451153:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.502503:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.534034:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.584397:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.634849:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.667622:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.719597:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.750815:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.801060:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.834417:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.884303:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.917280:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110115.967841:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.001013:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.050990:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.084425:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.134296:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.167607:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.217665:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.251376:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.300718:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.334232:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.384503:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.417452:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.467775:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.500919:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.550641:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.584134:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7314:7314:0207/110116.633833:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: CompoundImageBacking
[7264:7264:0207/110119.702445:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110119.703651:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
[7264:7264:0207/110119.704023:ERROR:browser_main_loop.cc(278)] Gdk: gdk_texture_download: assertion 'GDK_IS_TEXTURE (texture)' failed
```

### Additional context

`chromium` will normally play video on my machine, so maybe HW acceleration is not the blame.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers
@networkexception @emilylange 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379983
