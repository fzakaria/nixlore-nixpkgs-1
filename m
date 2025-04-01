From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: improved nickname handling
Date: Tue, 01 Apr 2025 14:40:00 +0000
Message-ID: <395195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395195
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

add an check what characters the nickname includes

```
Apr 01 17:36:56 nixos tor[116401]: Apr 01 17:36:56.032 [notice] Tor 0.4.8.16 running on Linux with Libevent 2.1.12-stable, OpenSSL 3.4.1, Zlib 1.3.1, Liblzma 5.6.4, Libzstd 1.5.6 and Glibc 2.40 as libc.
Apr 01 17:36:56 nixos tor[116401]: Apr 01 17:36:56.032 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://support.torproject.org/faq/staying-anonymous/
Apr 01 17:36:56 nixos tor[116401]: Apr 01 17:36:56.032 [notice] Read configuration file "/nix/store/y08anqn33r55pflvp1jy1dd0fwmx8sh6-torrc".
Apr 01 17:36:56 nixos tor[116401]: Apr 01 17:36:56.033 [warn] Failed to parse/validate config: Nickname 'transgirl_lucy', nicknames must be between 1 and 19 characters inclusive, and must contain only the characters [a-zA-Z0-9].
Apr 01 17:36:56 nixos tor[116401]: Apr 01 17:36:56.033 [err] Reading config failed--see warnings above.
Apr 01 17:36:56 nixos systemd[1]: tor.service: Control process exited, code=exited, status=1/FAILURE
```

### Steps to reproduce

do an underscore in nickname at tor settings

### Expected behaviour

warning from nix

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lucy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lucy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lucy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lucy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5la1bc3l0km05vskjajr992569i7fvxk-lix-2.91.1/share`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395195
