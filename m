From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Sat, 04 Jan 2025 09:34:22 +0000
Message-ID: <366922.c2570974781@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2570974781
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A pkgsCross.ucrtAarch64.zlib
/nix/store/80vkx649mh79lpvhvv6nshhlki7zj6bb-zlib-aarch64-w64-mingw32-1.3.1

$ ls -l result/bin
total 160
lrwxrwxrwx 5 root root     14 Dec 31  1969 libz.dll -> libz.dll.1.3.1
lrwxrwxrwx 5 root root     14 Dec 31  1969 libz.dll.1 -> libz.dll.1.3.1
-r-xr-xr-x 3 root root 162816 Dec 31  1969 libz.dll.1.3.1
```
