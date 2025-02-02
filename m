From: "aria-dos" <aria-dos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: Still laggy on nixos
Date: Sun, 02 Feb 2025 14:08:47 +0000
Message-ID: <378829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378829
X-GitHub-Login: aria-dos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The issues described [in Vesktop issue 669](https://github.com/Vencord/Vesktop/issues/669) still persist on NixOS when using `pkgs.vesktop`. Despite me clicking the 'update Vencord' button a couple times nothing seems to have changed after restarting the app/my system.

I suspect the way NixOS manages its packages/derivations means Vesktop cannot properly update the Vencord module, however I am unfamiliar with how this is done.

### Steps to reproduce

Open vencord and watch it lag.

### Expected behaviour

Vencord does not lag.

### Screenshots

_No response_

### Relevant log output

```console
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[5368:0202/150056.751347:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[5313:0202/150056.896898:ERROR:interface_endpoint_client.cc(725)] Message 0 rejected by interface blink.mojom.WidgetHost
[5386:0202/150101.433967:ERROR:ffmpeg_common.cc(970)] Unsupported pixel format: -1
```

### Additional context

Relates to [Vesktop issue 669](https://github.com/Vencord/Vesktop/issues/669)

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/y43mj3x0256cm2siypjb3jpk96g0sx9p-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.20250129.59e618d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ariados/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ariados/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ariados/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ariados/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zvj09ypbm7cgwkds1dpzb2lxwisb6vqb-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/y43mj3x0256cm2siypjb3jpk96g0sx9p-source`

### Notify maintainers

@getchoo
@Scrumplex
@vgskye
@pluiedev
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378829
