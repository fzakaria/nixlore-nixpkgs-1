From: "lordofwizard" <lordofwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 0ad Failed to launch, segmentation fault.
Date: Sun, 23 Mar 2025 06:51:51 +0000
Message-ID: <392289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392289
X-GitHub-Login: lordofwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Just did a clean install of this package via nix-shell. 

It gives segmentation fault by default. 

### Steps to reproduce

```
[lordofwizard@nixos:~]$ nix-shell -p zeroadPackages.zeroad-unwrapped


```

then just 
```
0ad
```

### Expected behaviour

It should work without a segfault and launch the game. 

### Screenshots

![Image](https://github.com/user-attachments/assets/724f5b13-8ed0-47df-8d23-9999bd39109b)

### Relevant log output

```console
Got the error

[lordofwizard@nixos:~]$ nix-shell -p zeroadPackages.zeroad-unwrapped
these 9 paths will be fetched (59.73 MiB download, 262.41 MiB unpacked):
  /nix/store/4klzrr6d8c3bpnkzxs1pc4dhv4hp868j-0ad-0.0.26
  /nix/store/mzjgmlsanazs0dyjx1ssjzy88cnj5azd-enet-1.3.18
  /nix/store/rplq8hinpsbwcsr8xcbkcq50r6fvsjr4-fmt-9.1.0
  /nix/store/8i5pr3k6k0djm878lv9n2sqdr3kaa8aw-gloox-1.0.28
  /nix/store/ssrvc9c8zyfv7wgm1wpy2k364qldf148-icu4c-67.1
  /nix/store/whqzqwxyz4c383simrfsnfywd8m7dn69-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib
  /nix/store/1k1asl6g9l6sysjpigy432y1j9mr1fpz-spidermonkey-78.6.0
  /nix/store/6z4z1wmky4mph0vk7cp43kd7baxzdpxc-webkitgtk-2.46.6+abi=4.0
  /nix/store/sn9ngkccbk6k8kvlz2x935gqkg1gh2fm-wxwidgets-3.2.6
copying path '/nix/store/rplq8hinpsbwcsr8xcbkcq50r6fvsjr4-fmt-9.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mzjgmlsanazs0dyjx1ssjzy88cnj5azd-enet-1.3.18' from 'https://cache.nixos.org'...
copying path '/nix/store/8i5pr3k6k0djm878lv9n2sqdr3kaa8aw-gloox-1.0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/whqzqwxyz4c383simrfsnfywd8m7dn69-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ssrvc9c8zyfv7wgm1wpy2k364qldf148-icu4c-67.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6z4z1wmky4mph0vk7cp43kd7baxzdpxc-webkitgtk-2.46.6+abi=4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1k1asl6g9l6sysjpigy432y1j9mr1fpz-spidermonkey-78.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sn9ngkccbk6k8kvlz2x935gqkg1gh2fm-wxwidgets-3.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4klzrr6d8c3bpnkzxs1pc4dhv4hp868j-0ad-0.0.26' from 'https://cache.nixos.org'...

[nix-shell:~]$ 0ad 
Segmentation fault (core dumped)

[nix-shell:~]$ 0ad --help
Segmentation fault (core dumped)
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.715908.7105ae395770`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```


### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392289
