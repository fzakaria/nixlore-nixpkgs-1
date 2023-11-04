From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.375 -> 0.376
Date: Sat, 04 Nov 2023 07:53:20 +0000
Message-ID: <265382.c1793374812@nixpkgs.nixlore.dev>
In-Reply-To: <265382@nixpkgs.nixlore.dev>
References: <265382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265382#issuecomment-1793374812
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package doesn't put any thing into `$out`, meaning this package isnt usable. You should write the phases to properly build this package

Can you clarify why you came to that conclusion? Here are the files that `hwdata` puts into `$out`:

```
$ nix build github:NixOS/nixpkgs/pull/265382/merge#hwdata
$ find result/
result/
result/share
result/share/hwdata
result/share/hwdata/pci.ids
result/share/hwdata/usb.ids
result/share/hwdata/oui.txt
result/share/hwdata/iab.txt
result/share/hwdata/pnp.ids
result/share/pkgconfig
result/share/pkgconfig/hwdata.pc
result/lib
result/lib/modprobe.d
result/lib/modprobe.d/dist-blacklist.conf
```
