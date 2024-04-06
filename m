From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sssd
Date: Sat, 06 Apr 2024 09:53:19 +0000
Message-ID: <302062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302062
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *sssd*

See

* https://hydra.nixos.org/job/nixpkgs/trunk/sssd.x86_64-linux
* https://hydra.nixos.org/build/255483628

### Build log
```
checking for NDR_KRB5PAC... yes
checking for SMBCLIENT... yes
checking for SAMBA_UTIL... yes
checking Samba's idmap plugin interface version... idmap test result is: 1
configure: error: Cannot determine Samba's idmap interface version, please use --with-smb-idmap-interface-version
```
### Additional context

Introduced by PR [#300156 to upgrade Samba to 4.20](https://github.com/NixOS/nixpkgs/pull/300156)

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240328.219951b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixpkgs-23.11"`
 - nixpkgs: `/home/aroussel/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302062
