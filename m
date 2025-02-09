From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_rtorrent_0.10.0_=E2=86=92_0.15.1?=
Date: Sun, 09 Feb 2025 22:56:24 +0000
Message-ID: <377624.c2646638487@nixpkgs.nixlore.dev>
In-Reply-To: <377624@nixpkgs.nixlore.dev>
References: <377624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377624#issuecomment-2646638487
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the issue I am seeing on exit: ```
1739141035 C Caught signal: 'Segmentation fault.
---DUMP---
Caught Segmentation fault, dumping stack:
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x440af5]
/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libc.so.6(+0x40620) [0x7f6f05447620]
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x51423b]
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x514325]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x6611d) [0x7f6f05c0911d]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x1f954) [0x7f6f05bc2954]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x1fa65) [0x7f6f05bc2a65]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x27557) [0x7f6f05bca557]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x99eb5) [0x7f6f05c3ceb5]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x26b1e) [0x7f6f05bc9b1e]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x1e1e2) [0x7f6f05bc11e2]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x22959) [0x7f6f05bc5959]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x24216) [0x7f6f05bc7216]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x243b5) [0x7f6f05bc73b5]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x24b06) [0x7f6f05bc7b06]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(+0x24d45) [0x7f6f05bc7d45]
/nix/store/s0h8qpiflqcrgxd4fl3p1wyr371x274r-curl-8.11.1/lib/libcurl.so.4(curl_multi_cleanup+0x1b8) [0x7f6f05c07278]
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x4c875c]
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x45d402]
/nix/store/xis0y3g491xxxamsr63s94pvp7zbjnv3-rakshasa-rtorrent-0.10.0/bin/rtorrent() [0x4c4190]

---END---
```
