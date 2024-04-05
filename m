From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.11] apacheHttpd: 2.4.58 -> 2.4.59
Date: Fri, 05 Apr 2024 08:36:54 +0000
Message-ID: <301769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301769
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes CVE-2024-27316, CVE-2024-27316 and CVE-2023-38709

Changes:
https://downloads.apache.org/httpd/CHANGES_2.4.59
(cherry picked from commit 331f875bded4c76bff24d73c77f27e945a56eaa2)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 301769` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  80 packages built:

- apacheHttpd
- apacheHttpd.dev
- apacheHttpd.doc
- apacheHttpd.man
- apacheHttpdPackages.mod_auth_mellon
- apacheHttpdPackages.mod_ca
- apacheHttpdPackages.mod_crl
- apacheHttpdPackages.mod_cspnonce
- apacheHttpdPackages.mod_csr
- apacheHttpdPackages.mod_dnssd
- apacheHttpdPackages.mod_fastcgi
- apacheHttpdPackages.mod_itk
- apacheHttpdPackages.mod_mbtiles
- apacheHttpdPackages.mod_ocsp
- apacheHttpdPackages.mod_perl
- apacheHttpdPackages.mod_pkcs12
- apacheHttpdPackages.mod_python
- apacheHttpdPackages.mod_scep
- apacheHttpdPackages.mod_spkac
- apacheHttpdPackages.mod_tile
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- gnome.file-roller
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- neko
- pantheon.file-roller-contract
- perl536Packages.GoferTransporthttp
- perl536Packages.GoferTransporthttp.devdoc
- perl536Packages.libapreq2
- perl536Packages.mod_perl2
- perl536Packages.mod_perl2.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.libapreq2
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- tomcat_connectors
- xsecurelock

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/301769
base-commit: 3fd216d9c45b63c57dd9a4b92c21b62626163068
