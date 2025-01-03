From: "platoali" <platoali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: 0ad
Date: Fri, 03 Jan 2025 12:57:37 +0000
Message-ID: <370584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370584
X-GitHub-Login: platoali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

I build the zeroad with the following command:

nix-shell -p zeroad

## Build log
 full build log is attached.

Build Log
```


../../binmodules/luasocket/src/mime.c: In function 'dot':
../../binmodules/luasocket/src/mime.c:690:16: warning: this statement may fall through [-Wimplicit-fallthrough=]
  690 |             if (state == 2)
      |                ^
../../binmodules/luasocket/src/mime.c:692:9: note: here
  692 |         default:
      |         ^~~~~~~
system_win32.c
telnet.c
tftp.c
timeval.c
transfer.c
version.c
url.c
vauth.c
vtls.c
warnless.c
wildcard.c
x509asn1.c
Linking luasocket
Linking zlib-lib
Linking lua-lib
Linking curl-lib
Linking mbedtls-lib
make: Leaving directory '/build/0ad-0.0.26-alpha/build/premake/premake5/build/gmake2.unix'
ERROR: Premake build failed
```
## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`

## Notify maintainers

Charlotte Van Petegem <nixpkgs@cvpetegem.be>

@chvp

---

Note for maintainers: Please tag this issue in your PR.

---

[adbuild.log](https://github.com/user-attachments/files/18299787/adbuild.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370584
