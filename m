From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request (or update?): libdbus-1-dev
Date: Fri, 20 Jun 2025 06:43:53 +0000
Message-ID: <418339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418339
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

`libdbus-1-dev` seems to provide `dbus-1.pc`. I'm try to develop a piece of software for KDE using rust and `dbus-rs`. I'm learning how it works, but the moment I run `cargo run` I get an error that `dbus-1.pc` needs to be installed

```
The system library `dbus-1` required by crate `libdbus-sys` was not found.
  The file `dbus-1.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.

HINT: you may need to install a package such as dbus-1, dbus-1-dev or dbus-1-devel.

  One possible solution is to check whether packages
  'libdbus-1-dev' and 'pkg-config' are installed:
  On Ubuntu:
  sudo apt install libdbus-1-dev pkg-config
  On Fedora:
  sudo dnf install dbus-devel pkgconf-pkg-config
```

### Upstream homepage

https://dbus.freedesktop.org

or 

https://dbus.freedesktop.org/doc/api/html/

### Source URL

I'm not familiar with `-dev` packages, possibly this:

https://gitlab.freedesktop.org/dbus/dbus

but there's a link with all bindings:

https://www.freedesktop.org/wiki/Software/DBusBindings/

### Licenses

```
LICENSES/AFL-2.1.txt
LICENSES/GPL-2.0-or-later.txt
```
https://gitlab.freedesktop.org/dbus/dbus/-/blob/main/COPYING

### Platforms

x86_64-linux, aarch64-linux

Not sure about Mac, it could be relevant if you are using MacOS and you try to develop an app that also targets linux. But we could start with just linux.

### Additional context

I haven't found any issue specifically related to development, only #284736 

Feel free to close this issue if not applicable. I will also investigate the usage of [zbus](https://github.com/dbus2/zbus) as a rust alternative for development

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418339
