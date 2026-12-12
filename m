From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 4.3.2-unstable-2026-11-29 -> 4.3.2-unstable-2026-12-10
Date: Sat, 12 Dec 2026 15:55:34 +0000
Message-ID: <601408.patch.0f9413579c22@nixpkgs.nixlore.dev>
In-Reply-To: <601408@nixpkgs.nixlore.dev>
References: <601408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601408/commits/0f9413579c22ba4cf8c4b36969564c0e55995c84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/deps.json   | 200 ++++++++++++++-------------
 pkgs/by-name/ve/velocity/package.nix |   6 +-
 2 files changed, 104 insertions(+), 102 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index 730f6561e64f..ad4977f8f7c3 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -646,102 +646,102 @@
    "jar": "sha256-fx1ZEJLVFCtqqnz1n5TEx01X2+7wOy+CYpSfjza6xuM=",
    "pom": "sha256-JCgbY4MutO8QZOfd/b57eWquGr+IeYrb9NC5ZpurpKQ="
   },
-  "io/netty#netty-buffer/4.2.21.Final": {
-   "jar": "sha256-SzQguKDjkog4iVdJryUPrDRUth7EipVDQ0X4FecgWwk=",
-   "pom": "sha256-iHlIraSB8fZEGL+Pp8ZCcnJBr8EmBb+QHOgJYT1E3tE="
+  "io/netty#netty-buffer/4.2.22.Final": {
+   "jar": "sha256-uHqU13SXb35yvEtEhzQ7XN75kv+SNkQH5VWUZkFOJ3c=",
+   "pom": "sha256-rg5Gz5obn6zZ6o/3oWYooBIUNIC68jiQN+RebVi6DSI="
   },
-  "io/netty#netty-codec-base/4.2.21.Final": {
-   "jar": "sha256-MZ9w+Yq1LCfDpGwf2PDzJ0a3urOb9+PxJvLD8tCrmyM=",
-   "pom": "sha256-KQyo9/AzThnG1R2lg9Nu+0+5gHWDvVfe/BFhWZmN41k="
+  "io/netty#netty-codec-base/4.2.22.Final": {
+   "jar": "sha256-QQTpQuiZR0GlkfL8ezHbvJPgBb1szgS2bvcQ8qeCId0=",
+   "pom": "sha256-bNU02JXjlbbpYW4O3fvr1NxEGNTJNVJBERPBtEiughM="
   },
-  "io/netty#netty-codec-compression/4.2.21.Final": {
-   "jar": "sha256-DC1P1+kapfFcXU6RtvO/6IgaFvAmDJ6C0Tg/VFMpOXQ=",
-   "pom": "sha256-AaCWWYkEmnEGGjhni1tTe8a3ZmNgEYmE7RUATTxfvBY="
+  "io/netty#netty-codec-compression/4.2.22.Final": {
+   "jar": "sha256-zi0kTeNExeFekhXynbYvURNz0So2Ol5iX1GMRb8asyE=",
+   "pom": "sha256-IjxLLnQzeJsB6V6c0dVQt5MB3T7SZ3y3ul/M4PocGWE="
   },
-  "io/netty#netty-codec-haproxy/4.2.21.Final": {
-   "jar": "sha256-vpSiNk1IlaYhP4rzeWpHxCZdxpOZlBgnFGfikmfaBmk=",
-   "pom": "sha256-wxF3lN3e+nChO/SXA2YBsu/9e5ry1ta1Y3/H3Ch+6xY="
+  "io/netty#netty-codec-haproxy/4.2.22.Final": {
+   "jar": "sha256-ys09I2kDamEEa8CTuCrVoT0VqOzRJhnmoO02txsvK4M=",
+   "pom": "sha256-7fgkWwGEK2opLA3OEaUzKkvLiYEYAk4XkYo8ZXxyyIo="
   },
-  "io/netty#netty-codec-http/4.2.21.Final": {
-   "jar": "sha256-+2G7qYd4Z0JNILGI3Wz3e+0U6C4WIqGb4F1FiG9BJM4=",
-   "pom": "sha256-z/59o78LlesaHJ1zLbcNgTmUxLndOajTvB8xEu7tN4g="
+  "io/netty#netty-codec-http/4.2.22.Final": {
+   "jar": "sha256-vgCJYvFMb29jLDaRKks5rL2CyzghJn3qI8Ms4FP/VHA=",
+   "pom": "sha256-U1OAZbdIiVoU7eToSIhrYINh3PlWnZq5kChft5+I4sY="
   },
-  "io/netty#netty-codec-marshalling/4.2.21.Final": {
-   "jar": "sha256-PbpC9vi6OLzkOcAaLYeQWEP2ZSLQnbcZhKWR2Ph8Tlg=",
-   "pom": "sha256-1HDQL7rUjp/PEpG8ceIvqnGQu/2oJ2GW+u1Ppw3AAoI="
+  "io/netty#netty-codec-marshalling/4.2.22.Final": {
+   "jar": "sha256-S7ugwKGKjrpUFagRpaPypOZ+QgX/Qa2J9iWs9AWywaw=",
+   "pom": "sha256-G7UIZiNizmcfnWi6AZ75ooqBcD+fkoIg5n1dfDHUaYs="
   },
-  "io/netty#netty-codec-protobuf/4.2.21.Final": {
-   "jar": "sha256-LO+mdkLgm/eEHwIrVNMHLnqOKgKQ4a+Hh8FH1DHKFF0=",
-   "pom": "sha256-LjeteiRyWHAzj/X0uJmI5WAx5fMw0XTmZbtrAktMmH0="
+  "io/netty#netty-codec-protobuf/4.2.22.Final": {
+   "jar": "sha256-GSI+8lSki1Zr/MVaEO24BdKmYEg3uPKer+u7TNqNtwM=",
+   "pom": "sha256-PLeGBj+qvoFdBU+0OuM9e8Q63bwF7fPw9CaJ3DUYB60="
   },
-  "io/netty#netty-codec/4.2.21.Final": {
-   "jar": "sha256-1t0EvFKx2GnhmBjJb4WYiDmMxxWl6KFYrjmjwQ1AwUg=",
-   "pom": "sha256-Hv3t26thqqs3UpQSmZBlKYgbixOvAMFloCKmQvPulwQ="
+  "io/netty#netty-codec/4.2.22.Final": {
+   "jar": "sha256-Dv+WlJZVJutTr8UlGQLBCWWZtFrR+upU2TzIcLs54TQ=",
+   "pom": "sha256-pgQtJz3z9+yKyWOul61Z9foYDg6YqrYI255C0wH/QpY="
   },
-  "io/netty#netty-common/4.2.21.Final": {
-   "jar": "sha256-fFAVh7lJa3nMZYIqTPU7B7UGfrrJUzuEhFJLlKsYLHQ=",
-   "pom": "sha256-B8DeLZ3wwaKFznhImwtKdrq9RUTs0AGw910hNztBDD8="
+  "io/netty#netty-common/4.2.22.Final": {
+   "jar": "sha256-iYmd8cKArbwiGZ0cNDQnWnbeRJyhaN1LtsfUyBMFv5M=",
+   "pom": "sha256-4Vo+9lEdCjYIMxia7pKXbEinqIxm3TyLb1+l5jcJcRw="
   },
-  "io/netty#netty-handler/4.2.21.Final": {
-   "jar": "sha256-3BzzBjIkq21UaPUew6Bkg56ZPrR+Mkwt5UbHkFLlsFE=",
-   "pom": "sha256-S0DwVYCvhDkORlVpg23HfXpfyTh9/4eoI6Rd8+05Ug8="
+  "io/netty#netty-handler/4.2.22.Final": {
+   "jar": "sha256-5ca6+uy6Ye157zctLStOSpYVp+ARnzC20IM4ylBvS3o=",
+   "pom": "sha256-P8sihQs+v1whBsRHTY7lylU9pJdNjFop7aaZ6E8gmJ8="
   },
-  "io/netty#netty-parent/4.2.21.Final": {
-   "pom": "sha256-hV+VU2xxn09Mj3GhneaMWv5qpYVw/70jZeyxO8ZUu7w="
+  "io/netty#netty-parent/4.2.22.Final": {
+   "pom": "sha256-eDvUhewya4IpE4zcT3FLsteuaPwahOegb2VQj+I1mfA="
   },
-  "io/netty#netty-resolver/4.2.21.Final": {
-   "jar": "sha256-O6U8caQSSPEM1J4n09lpkD8yc1PIvyGON4ypAricar0=",
-   "pom": "sha256-8SizHgKonuSImuKtN+zZt/Me4yCKq6fuK79nQCgN40E="
+  "io/netty#netty-resolver/4.2.22.Final": {
+   "jar": "sha256-ZprJ5vT/uthF9D/fkamgv9564ls4yTfeaJ1vFbDwicY=",
+   "pom": "sha256-3qL9l9yVnXFBpjfq9RBXXpwM6ht/5C/zBwnrKzYb/cc="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.21.Final": {
-   "jar": "sha256-FpSG1VLgxMztyfnSW5K9T+kobuYzhZqmqnAFEinC0bs=",
-   "pom": "sha256-CbLtg4fUG/fstCT6vfasDBk2EZ0I0KpDEr9gl92skJY="
+  "io/netty#netty-transport-classes-epoll/4.2.22.Final": {
+   "jar": "sha256-3ZYXOh2uAvb60PU0HKdgNLcoqOtcho6Bf+hU5aTT+LE=",
+   "pom": "sha256-DUg5H1hA08Lc8bk5sItu6HvtrUu2GzGMo6zTpaBu218="
   },
-  "io/netty#netty-transport-classes-io_uring/4.2.21.Final": {
-   "jar": "sha256-fW0351pIMK2ZVPx7wjtl1PQBrRkxvS0urK3jrVZFUFo=",
-   "pom": "sha256-Vn9GKDMR9d7KAPJpyBqyZ3G+vWKBgTbPc8ixkA4ShYc="
+  "io/netty#netty-transport-classes-io_uring/4.2.22.Final": {
+   "jar": "sha256-GEywLuVGVQpypq7uOmg5l1uzv1JiEQFBQMcHcFDyeUU=",
+   "pom": "sha256-EDd76ykghUGe4H+7wAgNYX1QOp1cjEFpYD4iYv7/HwU="
   },
-  "io/netty#netty-transport-classes-kqueue/4.2.21.Final": {
-   "jar": "sha256-dBxqtNXAy9L9IDKFdr+X6xJAr6PLM6QDEb+LVgNPpCA=",
-   "pom": "sha256-cLms/iiUZZSCcJfl+cIFNAXxEPVuLdVpAwduYmvVyZw="
+  "io/netty#netty-transport-classes-kqueue/4.2.22.Final": {
+   "jar": "sha256-l42cuKe8Yp4JbIMNnt6wWvlgexhwTvHQgyYDekV7Z5U=",
+   "pom": "sha256-G1McHEqwk7xf8l3rAgc7FScUo2GVOp/MsvhAqeC4vjM="
   },
-  "io/netty#netty-transport-native-epoll/4.2.21.Final": {
-   "jar": "sha256-CA8311h7ZMLlijVy4/xRKqoZiBRvPw/7SR8hllB1xXo=",
-   "pom": "sha256-R3/kGB5kmlu4gUehbIGpLzNSW8WBG9ZPNpCO1VUXBA0="
+  "io/netty#netty-transport-native-epoll/4.2.22.Final": {
+   "jar": "sha256-vSjGoQ9yuGQd1kuDhdTBGYIniJQO6YSMuCHusPJxkRc=",
+   "pom": "sha256-ogLyBminrQxT2JIA0slWT2wspcW43fEmJXQO2O22VCw="
   },
-  "io/netty#netty-transport-native-epoll/4.2.21.Final/linux-aarch_64": {
-   "jar": "sha256-YvPLLU9OaQiALVNL686zsMMC2m3kvdRWkThJv0FgEWI="
+  "io/netty#netty-transport-native-epoll/4.2.22.Final/linux-aarch_64": {
+   "jar": "sha256-zCoWum2jXs54qSb790lwiQvU+Vl277Lm8I+3AlW1Bhc="
   },
-  "io/netty#netty-transport-native-epoll/4.2.21.Final/linux-x86_64": {
-   "jar": "sha256-X0Ra1+jHk/at7leHanHtGgHTmZKm6f2ouy9yrTUVmaY="
+  "io/netty#netty-transport-native-epoll/4.2.22.Final/linux-x86_64": {
+   "jar": "sha256-wa8fC32xxzUmnE6vl2LJsrk8QaqZq4kGq9yw9bCMyrk="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.21.Final": {
-   "jar": "sha256-S80VOCYypxENMFZhq1bJAa8vPDIXg+HrcOVD8jOwnF4=",
-   "pom": "sha256-li81ZmL0/nJA4hqyhHEBAv8ECtr7FOWk1Lr/I4Yh6UE="
+  "io/netty#netty-transport-native-io_uring/4.2.22.Final": {
+   "jar": "sha256-1ZkYWFs3KmfvsUAkNDiKtmPwEh0W23Je9qF22kE9F7M=",
+   "pom": "sha256-h+YbuuvFPsSdmrB3GN4JKnaOtsPGnVCCHyTJ9PWtcL0="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.21.Final/linux-aarch_64": {
-   "jar": "sha256-HkT3sm9HlQsRm7DFvoC4rZavX7Fs2Nw+tBnJ73tHYVw="
+  "io/netty#netty-transport-native-io_uring/4.2.22.Final/linux-aarch_64": {
+   "jar": "sha256-56anf3QapyFGHMtxiLYiRaWuYtKlZ61OLLuVIOEU6yk="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.21.Final/linux-x86_64": {
-   "jar": "sha256-haD4Xzjlv6CQha4LOTSVFZ1fDtfLy5IEJHGsf47HgSQ="
+  "io/netty#netty-transport-native-io_uring/4.2.22.Final/linux-x86_64": {
+   "jar": "sha256-MKLYBItjsy+bjS+CALvxt6a7MDdhJi9/NkEp6sCp4wo="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.21.Final": {
-   "jar": "sha256-xHbTHCACiyeEJy9wfcXhqY5t8CMfTUwg383vKaXlXEM=",
-   "pom": "sha256-jryC73y1O6kWtLKGH42QOW5g0LNuUbZZu4yVv40FYA4="
+  "io/netty#netty-transport-native-kqueue/4.2.22.Final": {
+   "jar": "sha256-0/w5UOMBIDi5T6qhQ2MwV6xDJYNVE+obf85ceYKkZj0=",
+   "pom": "sha256-Q9iwChjniDuSDNqHsN5vlDGjkEvnB42h0L5h1yrFNJg="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.21.Final/osx-aarch_64": {
-   "jar": "sha256-8MuP2G3cDN/+cO9AsO8wArc3jcBRp8srbvhhqbUBrH8="
+  "io/netty#netty-transport-native-kqueue/4.2.22.Final/osx-aarch_64": {
+   "jar": "sha256-o9HwIwgxd2Rk6DKvvPPOJkxZAoOBexn/kdgqLQMqsss="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.21.Final/osx-x86_64": {
-   "jar": "sha256-a4vdrRIx8NPQ9aryjS0gsA8MVZMpGsuQKOC4mkH9efo="
+  "io/netty#netty-transport-native-kqueue/4.2.22.Final/osx-x86_64": {
+   "jar": "sha256-6teKU0RocFLlcGVaxmFkdmKtZUHM6cUdKEeUzHE4eI8="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.21.Final": {
-   "jar": "sha256-R4NuX/+i5KyplMXjH5kqEt8lEai+aX2b8QSsjI31FFk=",
-   "pom": "sha256-AfgW4g17qqbt8UDA6XNZn3VncuVXEvl4JIZvZIOXmtU="
+  "io/netty#netty-transport-native-unix-common/4.2.22.Final": {
+   "jar": "sha256-9k4J+GQa2q2L3fknazWeZXTLUdf4ciH6D5mcroeZMr8=",
+   "pom": "sha256-jRh6BKhh5vCKmo4GZ/6/aFblIXikKF3wKK/kNiSE/1E="
   },
-  "io/netty#netty-transport/4.2.21.Final": {
-   "jar": "sha256-O/4Lj+umE6umc7l6hlBz1XsH/RWu8TgIABgOoCz0HOQ=",
-   "pom": "sha256-Ye474ZCLv2lqocSXY+ivLH+QkKLoNuhPQD+T37PXbo4="
+  "io/netty#netty-transport/4.2.22.Final": {
+   "jar": "sha256-mEu85DzETFrwDXS2c1LYh2kARg17nB3ePpUyXQ5Xr0Q=",
+   "pom": "sha256-8qR0iC3oXAHRNh4ZD/VW4QeiBQ5O+aeD6WoZ21XHqJo="
   },
   "it/unimi/dsi#fastutil/8.5.19": {
    "jar": "sha256-x2emvct8tS/hMVyh9IkTiadeY7KhWmYphl13QN06jPI=",
@@ -851,11 +851,6 @@
    "module": "sha256-Ntn51ZofzGCTZ6rMqiSTGWA+Ukf2qP4RK3O6uSGscNg=",
    "pom": "sha256-HzMYoc7mPoCFCWJCzwYZpEuFdva1bCORoAzF4SdYR7Y="
   },
-  "net/minecrell#terminalconsoleappender/1.3.0": {
-   "jar": "sha256-Gv6hvKCVBo9/RIPwYf7tlHU740Iz3bDfnsOA/BTVqYU=",
-   "module": "sha256-7GWxbMkrkElhuvLsZAFBAOt7HJXkUQjw2LgmY260aoI=",
-   "pom": "sha256-wzbQod6xYk6k0YpZ+csv21R8sy3A3+emAWDgqXj5NaU="
-  },
   "net/sf/jopt-simple#jopt-simple/5.0.4": {
    "jar": "sha256-3ybMWPI19HfbB/dTulo6skPr5Xidn4ns9o3WLqmmbCg=",
    "pom": "sha256-amd2O3avzZyAuV5cXiR4LRjMGw49m0VK0/h1THa3aBU="
@@ -1229,31 +1224,24 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jline#jline-native/4.7.0": {
-   "jar": "sha256-81Fhrum54uP6VLfqLuxKXLDayorkXDlTeDxAeb4qaZU=",
-   "pom": "sha256-8foyr4FBooGonj5HCZ6lsfVczfu1/ZMJWfb+br4Y3Us="
-  },
-  "org/jline#jline-parent/3.20.0": {
-   "pom": "sha256-cXjGACAsS8Jux6S2IlXu829wVsrSpeYjnFdL7qXCEMo="
-  },
-  "org/jline#jline-parent/4.7.0": {
-   "pom": "sha256-k+l/hhpfNM/ssS/Ae4JYRtYGbuBBWQyefJM04VlHUbs="
+  "org/jline#jline-native/4.7.1": {
+   "jar": "sha256-9vNVptWz6e4H/AR4swx+iXp+Ds8ffpKfAlD5x+6fqcg=",
+   "pom": "sha256-pKQR1L6MXguioz6ptbrSHp9lqAZJ0VpTNipzPzJx44s="
   },
-  "org/jline#jline-reader/3.20.0": {
-   "jar": "sha256-rNHJTR4iiqe3li9psh7Tqf2CjrOmPkuvkIaVTmJq8fA=",
-   "pom": "sha256-2fF+3XIcAqExcgN21sB4eHgutrb6/rX/QkBKtXFD4TY="
+  "org/jline#jline-parent/4.7.1": {
+   "pom": "sha256-+Cmt5uFbweEgu5ZCOVAza0B8pPKuWlmQGNmyqvHapY4="
   },
-  "org/jline#jline-terminal-ffm/4.7.0": {
-   "jar": "sha256-wYN9smacb6z+xLaQtk+bgIvwMPrEpjT9+N6mlDUYpmI=",
-   "pom": "sha256-ns8bInD+Gq3ZMnaaUjd0o1DETAKn3DNnCPnQjjT76pk="
+  "org/jline#jline-reader/4.7.1": {
+   "jar": "sha256-CpFf/+v1GGsFsOg2/FsBLhT8eDbJwfws6hicMtfqRUY=",
+   "pom": "sha256-G1AEMquUkTTtLN3yWviUumim9uxoRQNudxVKaztSo20="
   },
-  "org/jline#jline-terminal/3.20.0": {
-   "jar": "sha256-EhJRcOeVUZum3IAQwHC1PHaq6StIXB43Uw5Uq13QjUM=",
-   "pom": "sha256-EMo7z1F48YUH8hCmOtljeJaFM0OtHBKRoBmhFvIWpUg="
+  "org/jline#jline-terminal-ffm/4.7.1": {
+   "jar": "sha256-t3TmunVapYK7xxIh0yfi4vn/LQX2i9yzju/l8vYPRJ8=",
+   "pom": "sha256-9Ke7ycRSNEt4ih/k1hzrJVzNdEfNxlCbMhh5pYAhLWU="
   },
-  "org/jline#jline-terminal/4.7.0": {
-   "jar": "sha256-zzQhjHZZtgMngu6PJBPLslhbWLomg9rSK5FYZVXvj+I=",
-   "pom": "sha256-4bYXccAi1j40bGJSXaFZpZCyVZ60tasly/EQb+epnbo="
+  "org/jline#jline-terminal/4.7.1": {
+   "jar": "sha256-FWmi1IrQv8oZ5v15aS/zWFgZmNUkTBDmTUd/CIPj4Xs=",
+   "pom": "sha256-04eoKoW7JkkfjZ1k6ptlvPsDz0POX/50MEzgM0eyGcQ="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -1493,11 +1481,25 @@
    "pom": "sha256-8RBRfWLGWYwhlLdkg5TzWGIoV9I9BKZCQIi3Qsnpcac="
   }
  },
- "https://repo.papermc.io": {
-  "repository/maven-public/com/velocitypowered#velocity-brigadier/1.0.0-20261110.144108-12/SNAPSHOT": {
+ "https://repo.papermc.io/repository/maven-public": {
+  "com/velocitypowered#velocity-brigadier/1.0.0-20261110.144108-12/SNAPSHOT": {
    "jar": "sha256-cU9YCkKkI7HS64RLu0DeyVLEgQmqUoKFQvTqvl/Ffrc=",
    "module": "sha256-KiNy68d9L0FYHy/RARMJeDQw+CZjQwTlHJQdRIlm2hA=",
    "pom": "sha256-Rl70+G0lYH/5UveIfbEfSvsuEv2m2wZqUJ50oNbifN0="
+  },
+  "io/papermc/pearl#pearl-bom/0.0.2": {
+   "module": "sha256-iFFjrBT4dRG2/gvnrIO8/e0CB2JIuvBu6zgbl4QT+Jo=",
+   "pom": "sha256-Ajnj/XtU0UKLn6r4aeKkrzRC05rwIh+V9S5DGkRYC1w="
+  },
+  "io/papermc/pearl#pearl-console-log4j/0.0.2": {
+   "jar": "sha256-mQIrvdA4em0QBxars0dnu+xYtALzpyBc4bWQe1pddew=",
+   "module": "sha256-0hrf9FsY8b2c9r4Ajtpfon3UvdNJvXta02W0d9ADr7c=",
+   "pom": "sha256-62F/ze8rd0yGbTLhou+NAdQbtcJs2TeOVbRVFcxosiU="
+  },
+  "io/papermc/pearl#pearl-console/0.0.2": {
+   "jar": "sha256-HLvTs+vF+2j3Z1DD/dUIcpoAZKn7SlSV6iqzxnEG234=",
+   "module": "sha256-SvkAFALgdanxzKP4nMi4ZD/kTs+ut4DnkvbN8e7kyps=",
+   "pom": "sha256-efq24sjyGWY5D6XUX7wwuNvcctY5q5UUbF0OndwcTnc="
   }
  }
 }
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 1eca3d6e3299..bd0b96ada018 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "4.3.2-unstable-2026-11-29";
+  version = "4.3.2-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "189dc72805e269f273874385225d86bdf06b0724";
-    hash = "sha256-JY3N0S0Kwqv8NeQoAPCzg/uMz6qbFW4Ye+k/hBXkgd8=";
+    rev = "729046f5b132e5ec40786acb7ac7d39e36461dda";
+    hash = "sha256-GTdBRl26NhpVKWJ9+/2G916H5o3Pxcy4PBQhShDBYsA=";
   };
 
   nativeBuildInputs = [
