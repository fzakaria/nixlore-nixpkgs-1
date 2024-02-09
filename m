From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ipmicfg
Date: Fri, 09 Feb 2024 15:32:53 +0000
Message-ID: <287509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287509
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ipmicfg

### Build log

```
# nixos-rebuild switch 
building Nix...
building the system configuration...
these 14 derivations will be built:
  /nix/store/3g56s5ivw546mbqhldj6an2gx1m25cbk-source.drv
  /nix/store/1hfcm3jkmwyv1ihgapjk4gj17ijggizj-ipmicfg-1.34.0.drv
  /nix/store/j7jpbkzakmy71g3qyf2ixnv0hcp726ch-system-path.drv
  /nix/store/rdf7nyn9s1ran6mm14gfyxid86vzaix5-dbus-1.drv
  /nix/store/039hzx3in93dkxywqfx697lpg6x1hmy5-X-Restart-Triggers-dbus.drv
  /nix/store/1i59lis33rgn4df2mlwzxx9f7bm2by1i-unit-dbus.service.drv
  /nix/store/69fiwfaf3rvy8zsqxk0xmginsnnishb5-unit-accounts-daemon.service.drv
  /nix/store/r1jz3y4hcgv7916pdf2bnkmqhswrzc2y-unit-dbus.service.drv
  /nix/store/dyljm544xiz3dmv474am7cnd26rgvqm4-X-Restart-Triggers-polkit.drv
  /nix/store/x909ab7s6vri19c1j8skwrng86j2k5hm-unit-polkit.service.drv
  /nix/store/72wvs7vxcsxfqqbshcdjlh88k47lk3ad-system-units.drv
  /nix/store/sii9iiyilc2r0ki070826aryabdm4gx7-user-units.drv
  /nix/store/k64r9m7bnhixn1lg1k5359i7l5z9dc49-etc.drv
  /nix/store/l3wkrf042q0azwgfm23qqpr2cy7ilz16-nixos-system-mymachine-23.11.3496.a77ab169a83a.drv
building '/nix/store/3g56s5ivw546mbqhldj6an2gx1m25cbk-source.drv'...

trying https://www.supermicro.com/wftp/utility/IPMICFG/IPMICFG_1.34.0_build.220906.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   201  100   201    0     0   3606      0 --:--:-- --:--:-- --:--:--  3654
100   150  100   150    0     0    523      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  166k    0  166k    0     0   389k      0 --:--:-- --:--:-- --:--:--  389k
unpacking source archive /build/IPMICFG_1.34.0_build.220906.zip
[/build/IPMICFG_1.34.0_build.220906.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/IPMICFG_1.34.0_build.220906.zip or
        /build/IPMICFG_1.34.0_build.220906.zip.zip, and cannot find /build/IPMICFG_1.34.0_build.220906.zip.ZIP, period.
do not know how to unpack source archive /build/IPMICFG_1.34.0_build.220906.zip
error: builder for '/nix/store/3g56s5ivw546mbqhldj6an2gx1m25cbk-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/1hfcm3jkmwyv1ihgapjk4gj17ijggizj-ipmicfg-1.34.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j7jpbkzakmy71g3qyf2ixnv0hcp726ch-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l3wkrf042q0azwgfm23qqpr2cy7ilz16-nixos-system-mymachine-23.11.3496.a77ab169a83a.drv' failed to build
```

### Notify maintainers

@sorki @JackTheEngineer @devhell 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.3496.a77ab169a83a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(me): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287509
