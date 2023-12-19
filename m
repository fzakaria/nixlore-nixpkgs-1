From: "burmudar" <burmudar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pyqt6-webengine
Date: Tue, 19 Dec 2023 17:58:51 +0000
Message-ID: <275464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275464
X-GitHub-Login: burmudar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build "nixpkgs#python311Packages.pyqt6-webengine"`

### Build log

https://gist.github.com/burmudar/b8907af71b8ecb8363a0b283980e4c25

### Additional context

* I originally encountered this problem with qutebrowser

### Notify maintainers

@LunNova @nrdxp

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 9 paths will be fetched (1.13 MiB download, 12.87 MiB unpacked):
  /nix/store/h2wgm7hikfw3ijjlcbdzkms49k42fqq3-adv_cmds-119-locale
  /nix/store/asdyzngnjsyqq3kk9njwv78z57ln5wsa-ed-1.19
  /nix/store/ndkl9srfa3fhgyw4iy1l04na7aszlrhp-file-5.44
  /nix/store/5aham0kbsx686331hximsdrdwmfxx0q1-gawk-5.2.1
  /nix/store/zr0b9g8kfa2fd9i0gmrzhpm2jgk0yh51-gnu-config-2021-01-25
  /nix/store/ib1ss12ny500fdgd2d1b9cp5q0lyarqj-gnumake-4.4
  /nix/store/yapsqvpiqj2dkd0rd9wfs1f6kcisqw7r-patch-2.7.6
  /nix/store/rwq18lggifjff65sk8jymhsnc11jsqrd-stdenv-darwin
  /nix/store/r2b6hm3xwfv4rv6w524mq1xznvgr7vqd-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/h2wgm7hikfw3ijjlcbdzkms49k42fqq3-adv_cmds-119-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/ib1ss12ny500fdgd2d1b9cp5q0lyarqj-gnumake-4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zr0b9g8kfa2fd9i0gmrzhpm2jgk0yh51-gnu-config-2021-01-25' from 'https://cache.nixos.org'...
copying path '/nix/store/ndkl9srfa3fhgyw4iy1l04na7aszlrhp-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/asdyzngnjsyqq3kk9njwv78z57ln5wsa-ed-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/5aham0kbsx686331hximsdrdwmfxx0q1-gawk-5.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r2b6hm3xwfv4rv6w524mq1xznvgr7vqd-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/yapsqvpiqj2dkd0rd9wfs1f6kcisqw7r-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/rwq18lggifjff65sk8jymhsnc11jsqrd-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(william): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/william/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275464
