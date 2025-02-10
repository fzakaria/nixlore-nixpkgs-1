From: "tyiop794" <tyiop794@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vorta: not launching
Date: Mon, 10 Feb 2025 03:57:38 +0000
Message-ID: <380810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380810
X-GitHub-Login: tyiop794
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Vorta is unable to launch because of a discrepancy between the system's Qt library (6.8.2) and the one which was used to compile vorta (6.8.1).

### Steps to reproduce

- launch vorta

### Expected behaviour

Vorta should launch.

### Screenshots

_No response_

### Relevant log output

```console
2025-02-09 21:50:17,511 - vorta.i18n - DEBUG - Loading translation succeeded for ['en-Latn-US', 'en-US', 'en'].
Cannot mix incompatible Qt library (6.8.2) with this library (6.8.1)
Aborted (core dumped)
```

### Additional context

I'm not sure whether this issue will resolve itself (if vorta is recompiled by hydra, for example), so I will submit this issue just in case.

### System metadata

fetching path input 'path:/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source'
these 7 paths will be fetched (0.79 MiB download, 12.05 MiB unpacked):
  /nix/store/qraqns84wjffzd8d3dgbdcyxg41czbd6-file-5.46
  /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116
  /nix/store/3g69kgyhn438bxli7nf202xz6sc3sln9-gnu-config-2024-01-01
  /nix/store/y0akgyz13jgxwm968bs8kay47zbxx638-gnumake-4.4.1
  /nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0
  /nix/store/dh9szsq14j2w2dx7pn219n27gwq7w3dn-stdenv-linux
  /nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/3g69kgyhn438bxli7nf202xz6sc3sln9-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/y0akgyz13jgxwm968bs8kay47zbxx638-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qraqns84wjffzd8d3dgbdcyxg41czbd6-file-5.46' from 'https://cache.nixos.org'...
copying path '/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116' from 'https://cache.nixos.org'...
copying path '/nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/dh9szsq14j2w2dx7pn219n27gwq7w3dn-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kamilyousuf/.config/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/home/kamilyousuf/.config/kdedefaults/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/home/kamilyousuf/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kamilyousuf/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/kamilyousuf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kamilyousuf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kamilyousuf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r7dh04pv6v6hc3w2v97423im7khkgd2s-lix-2.92.0/share`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`


### Notify maintainers

@Ma27 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380810
