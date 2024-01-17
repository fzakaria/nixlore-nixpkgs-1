From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuvc produces weird pkgconfig
Date: Wed, 17 Jan 2024 07:32:30 +0000
Message-ID: <281478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281478
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

libuvc seems to repeat its store path

### Steps To Reproduce

```
cat /nix/store/9x3jma2kw3wzcvw21pbygl9yfg0fl5gh-libuvc-unstable-2020-11-29/lib/pkgconfig/libuvc.pc
libdir=/nix/store/9x3jma2kw3wzcvw21pbygl9yfg0fl5gh-libuvc-unstable-2020-11-29//nix/store/9x3jma2kw3wzcvw21pbygl9yfg0fl5gh-libuvc-unstable-2020-11-29/lib
includedir=/nix/store/9x3jma2kw3wzcvw21pbygl9yfg0fl5gh-libuvc-unstable-2020-11-29//nix/store/9x3jma2kw3wzcvw21pbygl9yfg0fl5gh-libuvc-unstable-2020-11-29/include

Name: libuvc
Description: A cross-platform library for USB video devices
URL: https://github.com/libuvc/libuvc
Version: 0.0.6
Libs: -L${libdir} -luvc
Libs.private: -lusb-1.0
Cflags: -I${includedir}
Requires: libusb-1.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281478
