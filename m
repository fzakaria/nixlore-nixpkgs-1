From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong Framework Revision build date on Flutter
Date: Fri, 08 Mar 2024 23:31:37 +0000
Message-ID: <294375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294375
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I install Flutter from home-manager, but I get weird Framework Revision build date output from command `flutter doctor -v` on my terminal. It's too old and not make sense.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `flutter` on home manager files
2. Switch to next generation
3. Run `flutter-doctor -v`

### Expected behavior
It show a make sense Framework Revision build date.

### Screenshots
![Screenshot from 2024-03-08 23-45-30](https://github.com/NixOS/nixpkgs/assets/73734843/876157a9-417c-40c0-ab27-5072474cc5cd)

### Additional context
Not yet, just that

### Notify maintainers
@babariviere @ericdallo @FlafyDev @hacker1024 

### Metadata
```console
anifyuli@ThinkPad-X280:~
$ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.03 MiB download, 0.18 MiB unpacked):
  /nix/store/cc92grinhsyp2mq5sxlmz06z68gz1h98-binutils-wrapper-2.40
  /nix/store/q3d0dzimdzxlib72yfzpiq25r42qk13x-expand-response-params
  /nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0
  /nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info
  /nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux
copying path '/nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/q3d0dzimdzxlib72yfzpiq25r42qk13x-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/cc92grinhsyp2mq5sxlmz06z68gz1h98-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-25-generic, Ubuntu, 23.10 (Mantic Minotaur), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/home/anifyuli/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294375
