From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: Unable to screenshare on Wayland
Date: Thu, 28 Dec 2023 02:25:32 +0000
Message-ID: <277230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277230
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I attempt to screen share using `xdg-desktop-portal-hyprland` (xdph), I see the following errors (in [Additional Context](#additional-context)) in the console (I started `vencorddesktop` from Bash). I have not tested on Sway.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `$ vencorddesktop`
2. Join a call from DMs.
3. Try to share my screen, observe the output (in additional context).

### Expected behavior

Vesktop should be able to screen share just like ArmCord.

Developers exhibit polite and respectful behavior to new users.

### Screenshots

A screenshot would be useless, but Vesktop freezes and does not respond to input (or it might, but is very very slow).

### Additional context
```
[46538:1227/163949.950135:ERROR:shared_screencast_stream.cc(241)] PipeWire stream state error: no more input formats
[46538:1227/163949.950174:ERROR:shared_screencast_stream.cc(204)] PipeWire remote error: no more input formats
Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
    at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:101)
    at CreateVkInstance (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:493)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:379)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:301)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:556)
```
Original issues:
<https://github.com/Vencord/Vesktop/issues/306>
<https://github.com/Vencord/Vesktop/issues/307>
~~<https://github.com/Vencord/Vesktop/issues/308>~~ <https://gist.github.com/spikespaz/9cd3dba9be2ef110c8ecbdafcfd0f4da>

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277230
