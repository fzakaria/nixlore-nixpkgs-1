From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Mon, 01 Jul 2024 14:15:05 +0000
Message-ID: <311857.c2200269061@nixpkgs.nixlore.dev>
In-Reply-To: <311857@nixpkgs.nixlore.dev>
References: <311857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311857#issuecomment-2200269061
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this listed as merged, but I still get this: 

```
Checking that all programs called by absolute paths in udev rules exist... grep: warning: stray \ before /
OK
error: builder for '/nix/store/c5irgy0w9q8xivyr7cam1p0v37j88zz7-system-path.drv' failed with exit code 2
error (ignored): error: cannot unlink '/tmp/nix-build-virtualbox-modules-7.0.14-6.8.12.drv-0/build/virtualbox-7.0.14-modsrc': Directory not empty
error: 1 dependencies of derivation '/nix/store/1xfv36q8zcz6miybkqkiz20csnyjrza8-nixos-system-quasar-24.05.2310.7dca15289a1c.drv' failed to build
quasar in ~ 37m58s
BASHY $ uname -r
6.8.12
```
