From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jack2: Missing support for port properties
Date: Mon, 22 Jul 2024 13:02:36 +0000
Message-ID: <329150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329150
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

jack misses support for port properties.
```console
[nix-shell:~]$ jack_property -l
could not retrieve all properties
```
### Steps To Reproduce

See above

### Expected behavior
```console
[nix-shell:~]$ jack_property -l
4294967302
key: http://jackaudio.org/metadata/hardware value: Midi Through type: text/plain
key: http://jackaudio.org/metadata/pretty-name value: Midi Through type: text/plain
4294967303
key: http://jackaudio.org/metadata/hardware value: Midi Through type: text/plain
key: http://jackaudio.org/metadata/pretty-name value: Midi Through type: text/plain
```
### Additional context

https://github.com/NixOS/nixpkgs/pull/309801 and https://github.com/NixOS/nixpkgs/pull/245492 have fixes for the issue.

### Notify maintainers

@mweinelt @goibhniu

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30-rt30, NixOS, 23.11 (Tapir), 23.11.7122.9ddcaffecdf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329150
