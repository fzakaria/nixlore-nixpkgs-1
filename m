From: "wellWINeo" <wellWINeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for shadowsocks-rust to shadowsocks module
Date: Sat, 22 Feb 2025 12:39:39 +0000
Message-ID: <384226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384226
X-GitHub-Login: wellWINeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently shadowsocks-rust lacks service module for configuration. But core options for shadowsocks-rust and shadowsocks-libev are similar. So i think that would be nice to provide a package option to select shadowsocks implementation.

Also this resolves [this issue](https://github.com/NixOS/nixpkgs/issues/284530).

I've already done some naive implementation of that in my own flake [here](https://github.com/wellWINeo/my-nix/blob/main/common/shadowsocks.nix) 

Also the shadowsocks module has a bug that the `localAddress` property turns into `server` in the json config. This is confusing because `localAddress` and `server` are different settings in the config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384226
