From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] velocity: 4.3.2-unstable-2026-11-03 -> 4.3.2-unstable-2026-11-29
Date: Sat, 12 Dec 2026 01:15:40 +0000
Message-ID: <601119.patch.cf14a0a2c257@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119/commits/cf14a0a2c2576cbeafb638b3ec7876de24a3538b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/deps.json   | 316 +++++++++++++--------------
 pkgs/by-name/ve/velocity/package.nix |   6 +-
 2 files changed, 158 insertions(+), 164 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index f1310c475e18..730f6561e64f 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -19,23 +19,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.4": {
-   "pom": "sha256-AqHuNBhS7Y2MdzeMAFL8MmUiNGguQdslNqReqnhstQk="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.12.0": {
+   "pom": "sha256-m879ntH8KCB9lRVOcPkyB5UpnUuMtG3sSxesWVQDgtU="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.4": {
-   "jar": "sha256-g4Tzj28x/ZAq7K33iIdxENa0AxzVwn4GYESx5zg7Chs=",
-   "module": "sha256-6VdqrcAroD0RHkMszQ26olc1cfEEwYHPAqzSsI7lXgk=",
-   "pom": "sha256-oGe1iOL5eXSyXlsZb3mEev984twFH9aVTGdxRVVxm6w="
+  "com/diffplug/spotless#spotless-lib-extra/4.12.0": {
+   "jar": "sha256-c1x7WAXMftMDCCGbl3H/ibeFNZKn1rB+7e3DLbOS4fY=",
+   "module": "sha256-8Q7+qlz1/vkU7hihtJtKHntXS82jX7bP84B7pL5qmm4=",
+   "pom": "sha256-XuSKqFnbREO/bWKjUkVmtPV2FXlKOFz75u1Qsv+R8fw="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.4": {
-   "jar": "sha256-79Qo+eT98YfcDsoK7gINY5h0zYObRY85VmvxBfYVAqo=",
-   "module": "sha256-dhZnqdIEKkcep6TuLH7O/M94dXcb/U+nT6tytY5LGXI=",
-   "pom": "sha256-dfbXLrWG4Ys0TJRf3s+QuXeTOkgYr/CiLxN9zYvzhiY="
+  "com/diffplug/spotless#spotless-lib/4.12.0": {
+   "jar": "sha256-7xuQeE2ZtaK6T3LSbrphN1qOlNVE028UQGfZRfrQHrI=",
+   "module": "sha256-gaG8FYg8Fra4XIBvDinS+ayCDOo8EEu2iD6dKE1oywY=",
+   "pom": "sha256-vedpt19g5qp5bGxIhM+aX0f9D8OuPjkvPYCvNS223CY="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.4": {
-   "jar": "sha256-+rQVJxTGCH42/WdsWK0Vpb6vcdrqVXs+AhlQcjKEzNc=",
-   "module": "sha256-A9d5bq+otLpVHuI7Ot+nIM1hfxOR9zMKAlOgvBxW30k=",
-   "pom": "sha256-3mpDIdJYIIZgV01kaR+ym0Qjrv/0weE9BO+cP19HMZM="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.12.0": {
+   "jar": "sha256-fjyJ+mCd7/1Cwtx1VQYFKx0jaJsbhEAY8ZuD3fI5XDs=",
+   "module": "sha256-Qc9oXoSULL5Z7C2P8D1syvLw/RsvOIOq5pDG6uhAs64=",
+   "pom": "sha256-WSdkeS8j/LCuSNe9zdXL8nSYwZI8xWhySEuUpqRdJoE="
   },
   "com/google/code/gson#gson-parent/2.11.0": {
    "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
@@ -96,12 +96,12 @@
   "org/apache/commons#commons-parent/103": {
    "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
-   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.1.202611041320-r": {
+   "pom": "sha256-c/ZmqbWNzl24SFqzhiX1+FYxOTJb/2WHdyydK0tPMfE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
-   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
-   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.1.202611041320-r": {
+   "jar": "sha256-rMoJp350RA/SSvcsivTEluQmUNgJKkaRopNdnOIdBdc=",
+   "pom": "sha256-Gr6+qCCyGepfzwCTt27IDtwtw7+mbY8M2z2ixoUHsAs="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
    "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
@@ -304,20 +304,20 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.4": {
-   "jar": "sha256-g4Tzj28x/ZAq7K33iIdxENa0AxzVwn4GYESx5zg7Chs=",
-   "module": "sha256-6VdqrcAroD0RHkMszQ26olc1cfEEwYHPAqzSsI7lXgk=",
-   "pom": "sha256-oGe1iOL5eXSyXlsZb3mEev984twFH9aVTGdxRVVxm6w="
+  "com/diffplug/spotless#spotless-lib-extra/4.12.0": {
+   "jar": "sha256-c1x7WAXMftMDCCGbl3H/ibeFNZKn1rB+7e3DLbOS4fY=",
+   "module": "sha256-8Q7+qlz1/vkU7hihtJtKHntXS82jX7bP84B7pL5qmm4=",
+   "pom": "sha256-XuSKqFnbREO/bWKjUkVmtPV2FXlKOFz75u1Qsv+R8fw="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.4": {
-   "jar": "sha256-79Qo+eT98YfcDsoK7gINY5h0zYObRY85VmvxBfYVAqo=",
-   "module": "sha256-dhZnqdIEKkcep6TuLH7O/M94dXcb/U+nT6tytY5LGXI=",
-   "pom": "sha256-dfbXLrWG4Ys0TJRf3s+QuXeTOkgYr/CiLxN9zYvzhiY="
+  "com/diffplug/spotless#spotless-lib/4.12.0": {
+   "jar": "sha256-7xuQeE2ZtaK6T3LSbrphN1qOlNVE028UQGfZRfrQHrI=",
+   "module": "sha256-gaG8FYg8Fra4XIBvDinS+ayCDOo8EEu2iD6dKE1oywY=",
+   "pom": "sha256-vedpt19g5qp5bGxIhM+aX0f9D8OuPjkvPYCvNS223CY="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.4": {
-   "jar": "sha256-+rQVJxTGCH42/WdsWK0Vpb6vcdrqVXs+AhlQcjKEzNc=",
-   "module": "sha256-A9d5bq+otLpVHuI7Ot+nIM1hfxOR9zMKAlOgvBxW30k=",
-   "pom": "sha256-3mpDIdJYIIZgV01kaR+ym0Qjrv/0weE9BO+cP19HMZM="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.12.0": {
+   "jar": "sha256-fjyJ+mCd7/1Cwtx1VQYFKx0jaJsbhEAY8ZuD3fI5XDs=",
+   "module": "sha256-Qc9oXoSULL5Z7C2P8D1syvLw/RsvOIOq5pDG6uhAs64=",
+   "pom": "sha256-WSdkeS8j/LCuSNe9zdXL8nSYwZI8xWhySEuUpqRdJoE="
   },
   "com/electronwill/night-config#core/3.9.0": {
    "jar": "sha256-zYkFIL08aAz4LnnxYHHenI82cgai+EHHd9lEKJ80Prw=",
@@ -415,15 +415,15 @@
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.14.0": {
-   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  "com/google/code/gson#gson-parent/2.15.0": {
+   "pom": "sha256-M3Zkswrem2bjc7bvyhq6dCHB+P9jZDuKqLbQXY7+jos="
   },
   "com/google/code/gson#gson-parent/2.8.0": {
    "pom": "sha256-Dx2DabHp8bxLRnyNz92LWXM6rVtchBnDpZsvmrrwTNI="
   },
-  "com/google/code/gson#gson/2.14.0": {
-   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
-   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
+  "com/google/code/gson#gson/2.15.0": {
+   "jar": "sha256-ltPdhD3CkR3gHNq81QBky56GA1MQKgp4yW/YM9OW/H0=",
+   "pom": "sha256-QmvJaKTlIYZaWN0XpgOJ/tYZWhw1fj64vLfK4xOHvK4="
   },
   "com/google/code/gson#gson/2.8.0": {
    "jar": "sha256-xiIXY715xPHD3H91C18poLs4s2e4ExTE9xiW40DECCU=",
@@ -444,13 +444,14 @@
    "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
    "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
-  "com/google/errorprone#error_prone_annotations/2.48.0": {
-   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
-  },
   "com/google/errorprone#error_prone_annotations/2.50.0": {
    "jar": "sha256-RmdySHfx03pokgLaGR4j76dlfGLu+TzNrEBuzP5c3Qo=",
    "pom": "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I="
   },
+  "com/google/errorprone#error_prone_annotations/2.52.0": {
+   "jar": "sha256-JIIrJGotoyQAb8WhyUCx0s+c1xblMBVcOf6mldWrAcQ=",
+   "pom": "sha256-o8YaLdW8YFI0LOOmHlpvxUU5zBXmXbOs3J3jFx3R5YA="
+  },
   "com/google/errorprone#error_prone_parent/2.18.0": {
    "pom": "sha256-R/Iumce/RmOR3vFvg3eYXl07pvW7z2WFNkSAVRPhX60="
   },
@@ -463,12 +464,12 @@
   "com/google/errorprone#error_prone_parent/2.47.0": {
    "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
-  "com/google/errorprone#error_prone_parent/2.48.0": {
-   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
-  },
   "com/google/errorprone#error_prone_parent/2.50.0": {
    "pom": "sha256-q/RaAZ2xJbUP9VE07Cr5SuNRl2EDit8KYLm9e0uLYlQ="
   },
+  "com/google/errorprone#error_prone_parent/2.52.0": {
+   "pom": "sha256-Z/C40bLQb/npq+S3R9W0n+REVV0kyXVcfS8Ml0B7JeM="
+  },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
@@ -495,12 +496,12 @@
   "com/google/guava#guava-parent/33.6.0-jre": {
    "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
-  "com/google/guava#guava-parent/33.7.1-jre": {
-   "pom": "sha256-QBXmFaVnR1XIjYES2LvXY+iv3lYb52xnkGme211WCPU="
-  },
   "com/google/guava#guava-parent/33.7.2-jre": {
    "pom": "sha256-qBVw1TyHEDVeAhakQFr6k4NLF8TN0O2aqL7t46Eyu74="
   },
+  "com/google/guava#guava-parent/33.8.0-jre": {
+   "pom": "sha256-MbYUEg/yhY3YT97RGpa4wAy3WryL/N0UtlUQUOJ7zcE="
+  },
   "com/google/guava#guava/21.0": {
    "jar": "sha256-lyE5cYq8ikiT+njLqM97LJA/Ncl6r0T6MDGwZplItIA=",
    "pom": "sha256-wLAWqFx4TgHKUenWS/j+gM5AKyBv6ol7AyWNXm0P+A0="
@@ -518,16 +519,16 @@
    "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
    "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
-  "com/google/guava#guava/33.7.1-jre": {
-   "jar": "sha256-eW2OKKxk6DpHxMWTWo/sxGgmUKBLverXOO8PWjoObEY=",
-   "module": "sha256-wBLsy/seEqDAbtIxdczNGcig3LQ/GhaUdxWDqQbZXlY=",
-   "pom": "sha256-tbOA2yMtjZVkV/Ekpf+O00lY4HTc0gZRQEtSKYau/tw="
-  },
   "com/google/guava#guava/33.7.2-jre": {
    "jar": "sha256-tTCUIlf7k1+LLPql+Otb1ZxVX9jo0BuM6YkS4HfqYGw=",
    "module": "sha256-cXC0K9xqnL/XiiFC1t+0I0c1A8WEvtuuhdJDWdylAp8=",
    "pom": "sha256-XRUBqXIw+Q31TqMxZIMaYcZxSosqTGoE6Qu3KVgburw="
   },
+  "com/google/guava#guava/33.8.0-jre": {
+   "jar": "sha256-l7eew/LApjE6DC31HOGr34kH5lMYA0Z7ge/Kr5mzUWE=",
+   "module": "sha256-MdZdgVgdIU0HTD8JuxgqW1KTsfvsJ1SXlykCKI6cY4w=",
+   "pom": "sha256-kqKWco3I08Mhk/3rfwoedEOE8SNKtx0wZSP5ep0M1Rs="
+  },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
@@ -583,9 +584,9 @@
    "jar": "sha256-9UdeY+fonl22IiNImux6Vr0wNUN3IHehfCy1TBnKOiA=",
    "pom": "sha256-W3YhZzfy2pODlTrMybpY9uc500Rnh5nm1NCCz24da9M="
   },
-  "com/puppycrawl/tools#checkstyle/14.3.0": {
-   "jar": "sha256-ExVV3o8WIbMFgknHgpgvIBrcoiNyzezJa4sfVDXZF5Y=",
-   "pom": "sha256-B40l9CxoYGDqWKz6L48kWsBB/ROF4SILZakOqfXt390="
+  "com/puppycrawl/tools#checkstyle/14.4.0": {
+   "jar": "sha256-puc3CSzk4DSxy5uXWvQdfxZjjf+8wZflU7g3qVHMtSw=",
+   "pom": "sha256-NTa1V6aDgAl0BH0N4dZt8zWpg8RKiL+sXxsfatZktDQ="
   },
   "com/spotify#completable-futures/0.3.6": {
    "jar": "sha256-n0HBSTwY6CiJMqGDBzzjnhiGUtKsQBPt6rXHO7DYMZ8=",
@@ -645,102 +646,102 @@
    "jar": "sha256-fx1ZEJLVFCtqqnz1n5TEx01X2+7wOy+CYpSfjza6xuM=",
    "pom": "sha256-JCgbY4MutO8QZOfd/b57eWquGr+IeYrb9NC5ZpurpKQ="
   },
-  "io/netty#netty-buffer/4.2.20.Final": {
-   "jar": "sha256-eUE2/GvnjkSihsKxQgoYLhNcbQbrjDlwMMFVHuUKzM0=",
-   "pom": "sha256-qk6Ci8fJElWe5m947n8ew3+mnolVQuofqRcC37LFiYM="
+  "io/netty#netty-buffer/4.2.21.Final": {
+   "jar": "sha256-SzQguKDjkog4iVdJryUPrDRUth7EipVDQ0X4FecgWwk=",
+   "pom": "sha256-iHlIraSB8fZEGL+Pp8ZCcnJBr8EmBb+QHOgJYT1E3tE="
   },
-  "io/netty#netty-codec-base/4.2.20.Final": {
-   "jar": "sha256-WmbaJrhtfuzt2eDY/g4i7xczu/hz5HbLm4YK++0iIQw=",
-   "pom": "sha256-HvxTNHNJwEgKvNTrDE2ZsQlsgnKnJExad7u6eUnOJTw="
+  "io/netty#netty-codec-base/4.2.21.Final": {
+   "jar": "sha256-MZ9w+Yq1LCfDpGwf2PDzJ0a3urOb9+PxJvLD8tCrmyM=",
+   "pom": "sha256-KQyo9/AzThnG1R2lg9Nu+0+5gHWDvVfe/BFhWZmN41k="
   },
-  "io/netty#netty-codec-compression/4.2.20.Final": {
-   "jar": "sha256-frrkrIDAHi0nnQ5Q03e82vDPjy9leX4FeK/IEKZqtX0=",
-   "pom": "sha256-AqyGfdhAELR0gXIood3+ulPjPQk8roZqv1fVdh5LYec="
+  "io/netty#netty-codec-compression/4.2.21.Final": {
+   "jar": "sha256-DC1P1+kapfFcXU6RtvO/6IgaFvAmDJ6C0Tg/VFMpOXQ=",
+   "pom": "sha256-AaCWWYkEmnEGGjhni1tTe8a3ZmNgEYmE7RUATTxfvBY="
   },
-  "io/netty#netty-codec-haproxy/4.2.20.Final": {
-   "jar": "sha256-fDnruxKgZpdWlX6E+ajGDORXK4jrc5pSteh98JmgiRs=",
-   "pom": "sha256-oAivT/KkzXhH+RGyWPfYrg1kqNi41Gk3adb+bi+9fqo="
+  "io/netty#netty-codec-haproxy/4.2.21.Final": {
+   "jar": "sha256-vpSiNk1IlaYhP4rzeWpHxCZdxpOZlBgnFGfikmfaBmk=",
+   "pom": "sha256-wxF3lN3e+nChO/SXA2YBsu/9e5ry1ta1Y3/H3Ch+6xY="
   },
-  "io/netty#netty-codec-http/4.2.20.Final": {
-   "jar": "sha256-0IsNRzxIxh67K8TRRREfoXd4Mq7k0r4QJIkekE426vU=",
-   "pom": "sha256-Bze7XTARrVs4g5mnk5kKcodn3mt41BgS3cNl+xIP1rs="
+  "io/netty#netty-codec-http/4.2.21.Final": {
+   "jar": "sha256-+2G7qYd4Z0JNILGI3Wz3e+0U6C4WIqGb4F1FiG9BJM4=",
+   "pom": "sha256-z/59o78LlesaHJ1zLbcNgTmUxLndOajTvB8xEu7tN4g="
   },
-  "io/netty#netty-codec-marshalling/4.2.20.Final": {
-   "jar": "sha256-Sc6z9PKffymprLsxsTSxyIbY+4QyeNjatTC/g81t/Q0=",
-   "pom": "sha256-13ycArTM2o9pRp9okQovDyOVwXCWui35qskxBp/aDLE="
+  "io/netty#netty-codec-marshalling/4.2.21.Final": {
+   "jar": "sha256-PbpC9vi6OLzkOcAaLYeQWEP2ZSLQnbcZhKWR2Ph8Tlg=",
+   "pom": "sha256-1HDQL7rUjp/PEpG8ceIvqnGQu/2oJ2GW+u1Ppw3AAoI="
   },
-  "io/netty#netty-codec-protobuf/4.2.20.Final": {
-   "jar": "sha256-3Jldz8hByFk8SCYE04qrD6QU6afI6kncNuvxiAZKZHA=",
-   "pom": "sha256-w3X1fCck1BYwnx+tlelqQncXQOLLNftunEXcdNPLCLE="
+  "io/netty#netty-codec-protobuf/4.2.21.Final": {
+   "jar": "sha256-LO+mdkLgm/eEHwIrVNMHLnqOKgKQ4a+Hh8FH1DHKFF0=",
+   "pom": "sha256-LjeteiRyWHAzj/X0uJmI5WAx5fMw0XTmZbtrAktMmH0="
   },
-  "io/netty#netty-codec/4.2.20.Final": {
-   "jar": "sha256-9mFtfCbGGYx/o9lOIKGg0X6O+fwkM955L0AJzziwDBU=",
-   "pom": "sha256-OMPvVrQBlhSUTVxRrX6LvQXISfwl9g24bTACrLgX4OU="
+  "io/netty#netty-codec/4.2.21.Final": {
+   "jar": "sha256-1t0EvFKx2GnhmBjJb4WYiDmMxxWl6KFYrjmjwQ1AwUg=",
+   "pom": "sha256-Hv3t26thqqs3UpQSmZBlKYgbixOvAMFloCKmQvPulwQ="
   },
-  "io/netty#netty-common/4.2.20.Final": {
-   "jar": "sha256-WAf+9+thm8Cl0cDmyDGZ6pvKhQMgOj63PP3M7C0hV0M=",
-   "pom": "sha256-zG6VlcyFiD/kaBOO5hZB+ipzJp5sMk3M5GTEKjsnHJc="
+  "io/netty#netty-common/4.2.21.Final": {
+   "jar": "sha256-fFAVh7lJa3nMZYIqTPU7B7UGfrrJUzuEhFJLlKsYLHQ=",
+   "pom": "sha256-B8DeLZ3wwaKFznhImwtKdrq9RUTs0AGw910hNztBDD8="
   },
-  "io/netty#netty-handler/4.2.20.Final": {
-   "jar": "sha256-IR27ugdCmARrN/hBrZyontkZaPa56XQAyZq05hd7H5Y=",
-   "pom": "sha256-sC7+BtbgvflR33Rq0Q8CFtcnAPVzlvHBZ8B9MRiH4Ks="
+  "io/netty#netty-handler/4.2.21.Final": {
+   "jar": "sha256-3BzzBjIkq21UaPUew6Bkg56ZPrR+Mkwt5UbHkFLlsFE=",
+   "pom": "sha256-S0DwVYCvhDkORlVpg23HfXpfyTh9/4eoI6Rd8+05Ug8="
   },
-  "io/netty#netty-parent/4.2.20.Final": {
-   "pom": "sha256-lSS6vzD0vd1Ui9ULAPiSUtuDELrfU/xc/djfgeq/WeA="
+  "io/netty#netty-parent/4.2.21.Final": {
+   "pom": "sha256-hV+VU2xxn09Mj3GhneaMWv5qpYVw/70jZeyxO8ZUu7w="
   },
-  "io/netty#netty-resolver/4.2.20.Final": {
-   "jar": "sha256-y3pgJ+TzZvso3Op+H3CIyha9I8LMOOjd/ax3p3vRRNw=",
-   "pom": "sha256-FORPRvINvDB7PKqfiQAptQBZiEJbOQ8dX7OD50TZMZQ="
+  "io/netty#netty-resolver/4.2.21.Final": {
+   "jar": "sha256-O6U8caQSSPEM1J4n09lpkD8yc1PIvyGON4ypAricar0=",
+   "pom": "sha256-8SizHgKonuSImuKtN+zZt/Me4yCKq6fuK79nQCgN40E="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.20.Final": {
-   "jar": "sha256-gUQ4+ZC+Tt25l/S+5nYX4ZurhVTZ7ix72MnIrblwv2k=",
-   "pom": "sha256-K08HQfecY/ERmQzZAqZLwmbSuMWxM1txtIY0Gjk1Mug="
+  "io/netty#netty-transport-classes-epoll/4.2.21.Final": {
+   "jar": "sha256-FpSG1VLgxMztyfnSW5K9T+kobuYzhZqmqnAFEinC0bs=",
+   "pom": "sha256-CbLtg4fUG/fstCT6vfasDBk2EZ0I0KpDEr9gl92skJY="
   },
-  "io/netty#netty-transport-classes-io_uring/4.2.20.Final": {
-   "jar": "sha256-m0fRmnw5q+6vMJHDjA4dfeCpQKDjn6euUt7/8PM7gjI=",
-   "pom": "sha256-eu2e+isiXjHqQM5qNLw0MugvrgjsJSvZl+XQ2rbKPuQ="
+  "io/netty#netty-transport-classes-io_uring/4.2.21.Final": {
+   "jar": "sha256-fW0351pIMK2ZVPx7wjtl1PQBrRkxvS0urK3jrVZFUFo=",
+   "pom": "sha256-Vn9GKDMR9d7KAPJpyBqyZ3G+vWKBgTbPc8ixkA4ShYc="
   },
-  "io/netty#netty-transport-classes-kqueue/4.2.20.Final": {
-   "jar": "sha256-Yr5hUd+4p2o5AuLwt85BBILpEBXo7NyJ7p4JRMMM9us=",
-   "pom": "sha256-2u9OVwl2h5JV6tyiEs/ovkjSbe6lQz7MkR5pbfIVXwY="
+  "io/netty#netty-transport-classes-kqueue/4.2.21.Final": {
+   "jar": "sha256-dBxqtNXAy9L9IDKFdr+X6xJAr6PLM6QDEb+LVgNPpCA=",
+   "pom": "sha256-cLms/iiUZZSCcJfl+cIFNAXxEPVuLdVpAwduYmvVyZw="
   },
-  "io/netty#netty-transport-native-epoll/4.2.20.Final": {
-   "jar": "sha256-inCA7MSlToGl3L/dN1sOr4jkIwKOu9ZAmvS6N2+nlhg=",
-   "pom": "sha256-39PqulpAyUKprGXPA4D8J4jK74rrC/pY4nxslf8UUKo="
+  "io/netty#netty-transport-native-epoll/4.2.21.Final": {
+   "jar": "sha256-CA8311h7ZMLlijVy4/xRKqoZiBRvPw/7SR8hllB1xXo=",
+   "pom": "sha256-R3/kGB5kmlu4gUehbIGpLzNSW8WBG9ZPNpCO1VUXBA0="
   },
-  "io/netty#netty-transport-native-epoll/4.2.20.Final/linux-aarch_64": {
-   "jar": "sha256-GTGLHRYdfwkW4s0hhNWnuqHdtPXHoLA+KIFnj5GZM70="
+  "io/netty#netty-transport-native-epoll/4.2.21.Final/linux-aarch_64": {
+   "jar": "sha256-YvPLLU9OaQiALVNL686zsMMC2m3kvdRWkThJv0FgEWI="
   },
-  "io/netty#netty-transport-native-epoll/4.2.20.Final/linux-x86_64": {
-   "jar": "sha256-PxPV/FuW0aAiCcAIK+hLQwhzbairz/GChfu+86MzFDo="
+  "io/netty#netty-transport-native-epoll/4.2.21.Final/linux-x86_64": {
+   "jar": "sha256-X0Ra1+jHk/at7leHanHtGgHTmZKm6f2ouy9yrTUVmaY="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.20.Final": {
-   "jar": "sha256-Z4H6qt1LBHPsJ/o1/DscXvhsiq6SiknOCi6NAzMdK4k=",
-   "pom": "sha256-O0yh+bpRcolITk/x3vvRIVIT9qZPpkAeOdMAbEYzUSs="
+  "io/netty#netty-transport-native-io_uring/4.2.21.Final": {
+   "jar": "sha256-S80VOCYypxENMFZhq1bJAa8vPDIXg+HrcOVD8jOwnF4=",
+   "pom": "sha256-li81ZmL0/nJA4hqyhHEBAv8ECtr7FOWk1Lr/I4Yh6UE="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.20.Final/linux-aarch_64": {
-   "jar": "sha256-JlVTlwX71g7SwEQvsAyMuiXrmPEC3dXxm7YP6TuSdlQ="
+  "io/netty#netty-transport-native-io_uring/4.2.21.Final/linux-aarch_64": {
+   "jar": "sha256-HkT3sm9HlQsRm7DFvoC4rZavX7Fs2Nw+tBnJ73tHYVw="
   },
-  "io/netty#netty-transport-native-io_uring/4.2.20.Final/linux-x86_64": {
-   "jar": "sha256-7CJATwJg11znsbSjubYaFHJnHMa0Q5nEJSnPtC4fYT8="
+  "io/netty#netty-transport-native-io_uring/4.2.21.Final/linux-x86_64": {
+   "jar": "sha256-haD4Xzjlv6CQha4LOTSVFZ1fDtfLy5IEJHGsf47HgSQ="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.20.Final": {
-   "jar": "sha256-yQSni8RnRNnXG2ZSghEs3odnQFcPVCZ9cu9ArmUuuOc=",
-   "pom": "sha256-A8d4uVoZM11kbrrK2cB4wlTmshiFAF6M9Z9RFHoOT74="
+  "io/netty#netty-transport-native-kqueue/4.2.21.Final": {
+   "jar": "sha256-xHbTHCACiyeEJy9wfcXhqY5t8CMfTUwg383vKaXlXEM=",
+   "pom": "sha256-jryC73y1O6kWtLKGH42QOW5g0LNuUbZZu4yVv40FYA4="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.20.Final/osx-aarch_64": {
-   "jar": "sha256-pZMJIPmuQXqv36GbZcO2VzJqf3/Ei5/CfgcqV0s27F0="
+  "io/netty#netty-transport-native-kqueue/4.2.21.Final/osx-aarch_64": {
+   "jar": "sha256-8MuP2G3cDN/+cO9AsO8wArc3jcBRp8srbvhhqbUBrH8="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.20.Final/osx-x86_64": {
-   "jar": "sha256-BTFDx3sQ+n2Q7HapKwzUkExnCN9s5IVS71FHXkdGNeU="
+  "io/netty#netty-transport-native-kqueue/4.2.21.Final/osx-x86_64": {
+   "jar": "sha256-a4vdrRIx8NPQ9aryjS0gsA8MVZMpGsuQKOC4mkH9efo="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.20.Final": {
-   "jar": "sha256-b2ANXL08455QaA3mawDX5qllLax9CKWwIhAdcXy3+1I=",
-   "pom": "sha256-3K9DIoeXVCPJ+W/s44einOheNg/E+oQ9jaG30oxP3yQ="
+  "io/netty#netty-transport-native-unix-common/4.2.21.Final": {
+   "jar": "sha256-R4NuX/+i5KyplMXjH5kqEt8lEai+aX2b8QSsjI31FFk=",
+   "pom": "sha256-AfgW4g17qqbt8UDA6XNZn3VncuVXEvl4JIZvZIOXmtU="
   },
-  "io/netty#netty-transport/4.2.20.Final": {
-   "jar": "sha256-/08fgVjHFMG0he8QzyRW+9PBspMCVrcCh6633DrZR4M=",
-   "pom": "sha256-+xDrOkMot0XmgJzHR6GG8V0X1U94NBd0epK7BE+Wy+w="
+  "io/netty#netty-transport/4.2.21.Final": {
+   "jar": "sha256-O/4Lj+umE6umc7l6hlBz1XsH/RWu8TgIABgOoCz0HOQ=",
+   "pom": "sha256-Ye474ZCLv2lqocSXY+ivLH+QkKLoNuhPQD+T37PXbo4="
   },
   "it/unimi/dsi#fastutil/8.5.19": {
    "jar": "sha256-x2emvct8tS/hMVyh9IkTiadeY7KhWmYphl13QN06jPI=",
@@ -859,9 +860,9 @@
    "jar": "sha256-3ybMWPI19HfbB/dTulo6skPr5Xidn4ns9o3WLqmmbCg=",
    "pom": "sha256-amd2O3avzZyAuV5cXiR4LRjMGw49m0VK0/h1THa3aBU="
   },
-  "net/sf/saxon#Saxon-HE/12.9": {
-   "jar": "sha256-jzqSFqU3NnEyKT6su6nfBi6s6PixahhK9Z4uSDnUzUE=",
-   "pom": "sha256-+IDp0dQAyZwYkvWWTl/JIN0d7wViI1m5sFjzK1tCaXU="
+  "net/sf/saxon#Saxon-HE/13.1": {
+   "jar": "sha256-kZhu6NgMS6/OEN7P/wHmGMAL1jaPAQPaWbK4ixnPddM=",
+   "pom": "sha256-GNXlrhSJtGJbq/CtJFeEkfDsZy5TwQI/UOhyQGV0X8E="
   },
   "org/antlr#antlr4-master/4.13.2": {
    "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
@@ -994,10 +995,10 @@
    "module": "sha256-6FIddWJdQScsdn0mKhU6wWPMUFtmZEou9wX6iUn/tOU=",
    "pom": "sha256-9VqSICenj92LPqFaDYv+P+xqXOrDDIaqivpKW5sN9gM="
   },
-  "org/checkerframework#checker-qual/4.3.1": {
-   "jar": "sha256-ZsBhoZ4g+wBcFzFpU0q6e/eOkEqKbab+jG6X0nf200c=",
-   "module": "sha256-T3LItjroZ01VCMRRlRZiLpGxvY5BH/t9V3BrCT06GSc=",
-   "pom": "sha256-qVcw5/HpcmiP95Wf7t0VIxRBaGTAk4pBpzwLeqWhJe8="
+  "org/checkerframework#checker-qual/4.4.0": {
+   "jar": "sha256-X8/OCsUPQrF7fXUCPVr9ZCEfG8jumh3qO02eY3rpfp4=",
+   "module": "sha256-Xb0DivJAAzVkt9JRyrzdfPBlNTPKEm4ftycni811iY4=",
+   "pom": "sha256-CAtFBfgR3rG4MfdNd4u5M/xJcDpqjTcohrJucb5AZ+A="
   },
   "org/codehaus/mojo#animal-sniffer-annotations/1.17": {
    "jar": "sha256-kmVPST7P7FIILnY1Tw6/h2SNw9XOwuPDzblHwBZ0elM=",
@@ -1033,16 +1034,16 @@
   "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.0.202606012155-r": {
    "pom": "sha256-S4qHPLaFhEH/MSUDTbVU0leSL7cIIEeVtyAZDW+05iE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
-   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.1.202611041320-r": {
+   "pom": "sha256-c/ZmqbWNzl24SFqzhiX1+FYxOTJb/2WHdyydK0tPMfE="
   },
   "org/eclipse/jgit#org.eclipse.jgit/7.7.0.202606012155-r": {
    "jar": "sha256-onxHjV94vD2VRh8VOmDv3xYjknUCxopFetmplaNcWnw=",
    "pom": "sha256-owH00aR2nxrSVstU54V6Uq8n59A+UMo8UPTLZDw98SY="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
-   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
-   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.1.202611041320-r": {
+   "jar": "sha256-rMoJp350RA/SSvcsivTEluQmUNgJKkaRopNdnOIdBdc=",
+   "pom": "sha256-Gr6+qCCyGepfzwCTt27IDtwtw7+mbY8M2z2ixoUHsAs="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
    "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
@@ -1228,31 +1229,31 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jline#jline-native/4.4.8": {
-   "jar": "sha256-YG3KowfAQICtDRj8FQsHjYTCt5M+iTQ0x9cATHLd//w=",
-   "pom": "sha256-QFf4Qqvn/ErDMZm6rErKDYOqYLWKetmHZPKG0f519sc="
+  "org/jline#jline-native/4.7.0": {
+   "jar": "sha256-81Fhrum54uP6VLfqLuxKXLDayorkXDlTeDxAeb4qaZU=",
+   "pom": "sha256-8foyr4FBooGonj5HCZ6lsfVczfu1/ZMJWfb+br4Y3Us="
   },
   "org/jline#jline-parent/3.20.0": {
    "pom": "sha256-cXjGACAsS8Jux6S2IlXu829wVsrSpeYjnFdL7qXCEMo="
   },
-  "org/jline#jline-parent/4.4.8": {
-   "pom": "sha256-pCYD6SmvS/wrS5TtFkMWOjcIiDVV6201HyhQLfxB9u8="
+  "org/jline#jline-parent/4.7.0": {
+   "pom": "sha256-k+l/hhpfNM/ssS/Ae4JYRtYGbuBBWQyefJM04VlHUbs="
   },
   "org/jline#jline-reader/3.20.0": {
    "jar": "sha256-rNHJTR4iiqe3li9psh7Tqf2CjrOmPkuvkIaVTmJq8fA=",
    "pom": "sha256-2fF+3XIcAqExcgN21sB4eHgutrb6/rX/QkBKtXFD4TY="
   },
-  "org/jline#jline-terminal-ffm/4.4.8": {
-   "jar": "sha256-oxuAj6OEjCSRTKySeMRIPKHX+6KOY6Oio2/JtmNcysc=",
-   "pom": "sha256-lWwqJTmvnnVJsOeMeI/8mEm2KzrsIBVKZXKl61EyJWs="
+  "org/jline#jline-terminal-ffm/4.7.0": {
+   "jar": "sha256-wYN9smacb6z+xLaQtk+bgIvwMPrEpjT9+N6mlDUYpmI=",
+   "pom": "sha256-ns8bInD+Gq3ZMnaaUjd0o1DETAKn3DNnCPnQjjT76pk="
   },
   "org/jline#jline-terminal/3.20.0": {
    "jar": "sha256-EhJRcOeVUZum3IAQwHC1PHaq6StIXB43Uw5Uq13QjUM=",
    "pom": "sha256-EMo7z1F48YUH8hCmOtljeJaFM0OtHBKRoBmhFvIWpUg="
   },
-  "org/jline#jline-terminal/4.4.8": {
-   "jar": "sha256-BO66cNsurvhabJ4qJBNmeDNzAYn9I1lUCsTp2JAr7LE=",
-   "pom": "sha256-NiL4uENwXjNDoXkd6G2TH9TVBA39BZUW8jE7yy3+eEI="
+  "org/jline#jline-terminal/4.7.0": {
+   "jar": "sha256-zzQhjHZZtgMngu6PJBPLslhbWLomg9rSK5FYZVXvj+I=",
+   "pom": "sha256-4bYXccAi1j40bGJSXaFZpZCyVZ60tasly/EQb+epnbo="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -1466,13 +1467,12 @@
    "jar": "sha256-hpgdL1CrFe6+GpD4Q6GV8o8L0e5SJV12pz7AtLfsec0=",
    "pom": "sha256-+jUpmw0MRzE9cDZKddILmsOoh0Q8Yyx+z1C6ffiHG+U="
   },
-  "org/xmlresolver#xmlresolver/5.3.3": {
-   "jar": "sha256-H+TVuS9wjc24LbzhKRngFx5rXKYsbcpiIEg2JQmP618=",
-   "module": "sha256-DeilBgQ5G2UDnI/6PxQRiSJ+x5rFMyPhPiunKIy3no4=",
-   "pom": "sha256-JhradtnmZ2AI3Kw3ek1FiXSRZrYGVZ9Z8uRepi2Ldew="
+  "org/xmlresolver#xmlresolver/6.1.0": {
+   "jar": "sha256-v3h6Rpz8WR46iW3I7ziMLIvOEVAMx9N67RYRNyg4IDM=",
+   "pom": "sha256-LG6iTZqqV1XZKXEz6+iFfGq7Bu9FmOGwi+3QVKhTw7E="
   },
-  "org/xmlresolver#xmlresolver/5.3.3/data": {
-   "jar": "sha256-sMSHrS8+VYvo2CnJFtJFjRCspqW6+npNBSS3CEXkilw="
+  "org/xmlresolver#xmlresolver/6.1.0/data": {
+   "jar": "sha256-HW5NuZQBroujw5CrfLTXlKRghOGja9yvrpHiM458Ww0="
   },
   "org/yaml#snakeyaml/1.26": {
    "jar": "sha256-2H1gflAIhTVsA8HK5h6MLgXWl9+Hh9WroTSEwut2qEQ=",
@@ -1493,17 +1493,11 @@
    "pom": "sha256-8RBRfWLGWYwhlLdkg5TzWGIoV9I9BKZCQIi3Qsnpcac="
   }
  },
- "https://repo.papermc.io/repository/maven-public/com": {
-  "velocitypowered#velocity-brigadier/1.0.0-20261110.144108-12/SNAPSHOT": {
+ "https://repo.papermc.io": {
+  "repository/maven-public/com/velocitypowered#velocity-brigadier/1.0.0-20261110.144108-12/SNAPSHOT": {
    "jar": "sha256-cU9YCkKkI7HS64RLu0DeyVLEgQmqUoKFQvTqvl/Ffrc=",
    "module": "sha256-KiNy68d9L0FYHy/RARMJeDQw+CZjQwTlHJQdRIlm2hA=",
    "pom": "sha256-Rl70+G0lYH/5UveIfbEfSvsuEv2m2wZqUJ50oNbifN0="
-  },
-  "velocitypowered/velocity-brigadier/1.0.0-SNAPSHOT/maven-metadata": {
-   "xml": {
-    "groupId": "com.velocitypowered",
-    "lastUpdated": "20261110144113"
-   }
   }
  }
 }
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index c11931971c1d..1eca3d6e3299 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "4.3.2-unstable-2026-11-03";
+  version = "4.3.2-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "c80f44fbaa598538414d63f0f89795a47e3c10eb";
-    hash = "sha256-mW0nnv65JNTMAtXgGTseZufpMlrw+MtNb6PTNlUtTes=";
+    rev = "189dc72805e269f273874385225d86bdf06b0724";
+    hash = "sha256-JY3N0S0Kwqv8NeQoAPCzg/uMz6qbFW4Ye+k/hBXkgd8=";
   };
 
   nativeBuildInputs = [
