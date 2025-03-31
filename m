From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Mon, 31 Mar 2025 17:56:36 +0000
Message-ID: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm trying to get my Epson ET-M1170 to print.  The generic drivers do not work.  The Epson driver provided in the https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ep/epson-escpr2/package.nix package does not work either.  I have confirmed on Epson's website that I should be using the v2 package and not the v1 version.  The particular error being reported is `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`.  Relatedly, in the "filter for" dialog when configuring the printer and selecting drivers, no additional drivers become visible to the system after installation of the package.  I have only tested this in KDE Plasme 6, but it is probably a more common bug that just in that DE.

### Steps to reproduce

Use `find` to locate the literal `.pdd` file in `/nix/store` and specify that as the print driver manually.  Then try to do anything with the printer.

### Expected behaviour

The printer prints.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.716438.7ffe0edc685f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anadon/.config/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/anadon/.config/kdedefaults/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/j0yfk7plbgl9y11zn629r199h2f9286s-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/cpmljdgnvjqr50sxkm8rnr505ykrpg1n-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8ibxhvl176gci4vsn4kair1lbc04mdwb-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/anadon/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anadon/.nix-profile/etc/xdg/nix/nix.conf:/home/anadon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/anadon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anadon/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r42v4ffs49wljz8lpq0za5hp7in9fw1d-lix-2.91.1/share`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@ma9e @Ma27  @Shawn8901 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394969
