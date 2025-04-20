From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] animeko: 4.8.2 -> 4.9.0
Date: Sun, 20 Apr 2025 07:02:43 +0000
Message-ID: <400279.patch.8f427afd3d3a@nixpkgs.nixlore.dev>
In-Reply-To: <400279@nixpkgs.nixlore.dev>
References: <400279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400279/commits/8f427afd3d3ad5dc03dbc8063578bbeb3b836eb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/deps.json   | 219 ++++++++++------------------
 pkgs/by-name/an/animeko/package.nix |   4 +-
 2 files changed, 82 insertions(+), 141 deletions(-)

diff --git a/pkgs/by-name/an/animeko/deps.json b/pkgs/by-name/an/animeko/deps.json
index 358014407368..a8a33ab6ff92 100644
--- a/pkgs/by-name/an/animeko/deps.json
+++ b/pkgs/by-name/an/animeko/deps.json
@@ -178,82 +178,82 @@
    "module": "sha256-p+/urPLRetxNBttusv/ZkRf/UllUPqjH1vLzbWLawTw=",
    "pom": "sha256-2iS/vOWDd2juWR/jxTs3X9GFbeXMYPX9OTDffLANuWM="
   },
-  "androidx/room#androidx.room.gradle.plugin/2.7.0-alpha12": {
-   "pom": "sha256-yj54oscSxkgic5PEqWga4uLQnFOTEG5JJUynpU8ri2Q="
-  },
-  "androidx/room#room-common-jvm/2.7.0-alpha12": {
-   "jar": "sha256-vVfDz70TEKkq/Vz0NbxISkaOyB8nUROc5pgB7bKgPSQ=",
-   "module": "sha256-WHr0TRo1wrKndEEx6MTQ+WyjWGJPzXpZgDFFzqx7PMI=",
-   "pom": "sha256-d/fNJDrbKJ0Qi7jibM5jHHZLX3v/9nTJXCIyNwHbao8="
-  },
-  "androidx/room#room-common/2.7.0-alpha12": {
-   "module": "sha256-1/9uFEC4qz7FiCQZE0kL7h85ePpGVJDf3q/fhm+5Tj8=",
-   "pom": "sha256-omw3Vy/OGFNPe9qHFnV1ppv2P9BY89OHI/4ZLV8waO8="
-  },
-  "androidx/room#room-compiler-processing/2.7.0-alpha12": {
-   "jar": "sha256-6km7jp6u30iaMzn9F+XDFp53mzBJRnmmahzanN9yjZc=",
-   "module": "sha256-vIzct5iUkg2KKmlq9qPHA8RYBA/OsBTzGJyIMiCyf2s=",
-   "pom": "sha256-E8HaFHQG1Mv02vlPwIIzOU3x9wfpRmP2cdK1kKDNa8c="
-  },
-  "androidx/room#room-compiler/2.7.0-alpha12": {
-   "jar": "sha256-FcIvyj0NuQsMl7VWGHo3hdmc9pQgbkdbrT1ZRl1PWr4=",
-   "module": "sha256-P5H6E+TdOm1ft+DxiXw6SqHDCD+Q4qH4xw39c4+C9lQ=",
-   "pom": "sha256-KQOfQgt13xXqgpnruBIlThNya5xeCnGsCZOS4Qa8/Ik="
-  },
-  "androidx/room#room-external-antlr/2.7.0-alpha12": {
-   "jar": "sha256-JdkYtjvntMke2Uwib5Xt/43gkmq7qPVG+x8Vn93o4T4=",
-   "module": "sha256-TrpLbQuYpADyfwmHIUmPdRYiH1RxvY89O9Cs4vDZxl8=",
-   "pom": "sha256-fxVYy60eqWnltcSFHLyabXp7Kj7toqoYszCMbrE681o="
-  },
-  "androidx/room#room-gradle-plugin/2.7.0-alpha12": {
-   "jar": "sha256-fW36P1SYP3oEq//vjadzG4qhQcI3oWx+FwEAbCB7Ptc=",
-   "module": "sha256-l3eS6f4Acx96pGLgcx+u5bXZ9qa6vl59NjFyMutfQfM=",
-   "pom": "sha256-1rWeIHDBForZ/wGW9zp0fYFwyzez2m4x+dcLXa4fZOY="
-  },
-  "androidx/room#room-migration-jvm/2.7.0-alpha12": {
-   "jar": "sha256-3ZPn8xaPkXu4Bwq3mCqIkjf2NwDlS+mRnOS1clolNZo=",
-   "module": "sha256-qv1bB8KNjs+TTWj4vavGgNr+0Sz6Q8SsEAkFKBJPd8Y=",
-   "pom": "sha256-fhX9VcNSHpAhQlzjmaCUQsDpHe9cvo1JCXLyzoBpdng="
-  },
-  "androidx/room#room-migration/2.7.0-alpha12": {
-   "module": "sha256-tvpA4nHCc8eSCLIMIp6UwBFuGiwIi2bje2fHWwVomMU=",
-   "pom": "sha256-eyeBLHA6xb650IgGVTnm3b5RiHydlXsVIRwXZZVCPUY="
-  },
-  "androidx/room#room-paging-jvm/2.7.0-alpha12": {
-   "jar": "sha256-8eq0cWEpa7Chvh/ETJomJuxy/bmq2aV+wfXy2NVv570=",
-   "module": "sha256-k9EkoeUgY1HStj3VJkw3etQFCt7wodABofYv6hK2r68=",
-   "pom": "sha256-HzCnvH7nbNT3fqvIOVd0ae2fCXJRbYyIlAqHwJhPEhs="
-  },
-  "androidx/room#room-paging/2.7.0-alpha12": {
-   "module": "sha256-rIVwoT4V3FRWBpleaEbWJcjy0u+ggDpzWJ0azatdmiQ=",
-   "pom": "sha256-LkTawz4BRwtgPaD4N7Ac9tI6Ks4RBqGeLbLvTJb+MNc="
-  },
-  "androidx/room#room-runtime-jvm/2.7.0-alpha12": {
-   "jar": "sha256-wQoKLNzW+kaRStQ8peUWd/+mDxqWVb8HC50SE6LLr/4=",
-   "module": "sha256-qNqUOyV7QIqgE3+z/GyRCp8bg+RqNuTnz5zdTnbbyuM=",
-   "pom": "sha256-de7mzhPqWGpqwi3U+M/UmKNYvNvZ6ZMYMNxasX41DFM="
-  },
-  "androidx/room#room-runtime/2.7.0-alpha12": {
-   "module": "sha256-pYfL45gfA4BNW2J6xms8c9/lPygsbxKGsTGZTW6Oam8=",
-   "pom": "sha256-ELSNiyC2ocDA+RZVAiT8bnzmEi/E1pr8DVpfX8ZQ8Po="
-  },
-  "androidx/sqlite#sqlite-bundled-jvm/2.5.0-alpha12": {
-   "jar": "sha256-t7HASfa2ROVAy9yiRV10WVqmWeLW4+NdgIdEHeRZl34=",
-   "module": "sha256-UleARtAY5e3SUcpsRrQ3tMvAQHjwEKA76PSzYoZgxZk=",
-   "pom": "sha256-78+lq8Y67mBVwf3IgIMsdn1uVMuwzc01JRzn+KkfaIY="
-  },
-  "androidx/sqlite#sqlite-bundled/2.5.0-alpha12": {
-   "module": "sha256-GXsmvTZeKXVMkVHa2ms0LUpKqwnKGXb4/Lh7UJhQ8vE=",
-   "pom": "sha256-GQwcWJN4BQWulDNv3Z1EB5Ltnz38TsMuFgO8SmtjhyI="
-  },
-  "androidx/sqlite#sqlite-jvm/2.5.0-alpha12": {
-   "jar": "sha256-t9AnSGD6xSvO2p1wRYwHCgoNDz9SfnLDcItXTMhexB4=",
-   "module": "sha256-sudOhfPS09ZsgCaXXZYQ3WyhYpTu8cGtmjYb3D0Jbv8=",
-   "pom": "sha256-sSST5i5sQB1qhRjj0A/iOSoh+O4ASbSz5y53CCKbdtc="
-  },
-  "androidx/sqlite#sqlite/2.5.0-alpha12": {
-   "module": "sha256-CCiPY9o1W6ENdBSSLKHV7tsdwGQnxdlb00Q1nvpjMK8=",
-   "pom": "sha256-NmVLehNUoG/V+cTjCmWR46jMns9xakRy4mh4KxobeSE="
+  "androidx/room#androidx.room.gradle.plugin/2.7.0": {
+   "pom": "sha256-jO03tXX2KgGYh6AvgkEd9plwN+69ODbdJRNCh6kjpZw="
+  },
+  "androidx/room#room-common-jvm/2.7.0": {
+   "jar": "sha256-sqALiMi42BDQfsvfkv3/R9t/DqiE7+XDHNp6UmybGuU=",
+   "module": "sha256-spo0zB4zdf2SApU2qych9SCnOxwAAAc5935I684GnrM=",
+   "pom": "sha256-jqAbXXin7uVpeXWrXQ71uKrR+VZtyRWxgHhY9rknC+g="
+  },
+  "androidx/room#room-common/2.7.0": {
+   "module": "sha256-7HbDv4WtRYn9CMNSIAGv+niXDrd3IQfLXgbvYON6dOs=",
+   "pom": "sha256-/NHMaEUFNJFmGFvnQAFSeTMc+tb8gbp6Dwqc5bHYvjM="
+  },
+  "androidx/room#room-compiler-processing/2.7.0": {
+   "jar": "sha256-uWCePhQVdZWKAhfe54YQqx5xVwm3XvOD6Fn7lu+wDfA=",
+   "module": "sha256-r+YNX3hAYJyB8/eNj+iJmkdUfZbSh4S9Don0d3WIM3U=",
+   "pom": "sha256-re9BpiiLw/dND2YQ/kaZzO8QCpCk85Xbcm6kke6mDRI="
+  },
+  "androidx/room#room-compiler/2.7.0": {
+   "jar": "sha256-2QjokrEGOdKTIOpNZL6hxAPgVYKhY1mFVtXqI+sEsM0=",
+   "module": "sha256-GdNDFFyug3uwErJLIjLamd/3c/3txYWIpofScOA6HWM=",
+   "pom": "sha256-I0WACHZFgR4KU5COgKdbp5rRq+SHuAx2LfUAv59sCis="
+  },
+  "androidx/room#room-external-antlr/2.7.0": {
+   "jar": "sha256-a/eUv/6N4mOCZQJRG0x98FcDErbMmTEsp/xr2wiAyh4=",
+   "module": "sha256-MWfDNMTvWzrm9Hz/Xc1gFBGoeZwNkF/go7ajUoxhfSE=",
+   "pom": "sha256-32NsPDSZkkgDFp8ogHawWP1sDwcFsIdXYvu5K9FtTkA="
+  },
+  "androidx/room#room-gradle-plugin/2.7.0": {
+   "jar": "sha256-WGQDSy8Jp8aqbeKTYYpbO89705g9eSwWZRTeR6hKGo0=",
+   "module": "sha256-SJ6pyGRF5MjsvLSN6d/pU07e2ssp07IkuDg6+PvfDb4=",
+   "pom": "sha256-gtTxMUDD52vJq3mo+8RpY24RGCLZL+T+dA3WjZSoYkQ="
+  },
+  "androidx/room#room-migration-jvm/2.7.0": {
+   "jar": "sha256-jFzsjy1docuf3pYP3SJTu/xr50+aSgPs24LaF2YiMaw=",
+   "module": "sha256-I8rhKFYmQ1YmBrTgdWsM3JJWSyp7tYQvf9BOsJsQgcA=",
+   "pom": "sha256-BxT33w6jjXRHmxSpQr/08kYsR8jxixPJZa8VX8+rmic="
+  },
+  "androidx/room#room-migration/2.7.0": {
+   "module": "sha256-DE8cr5FSvrgFxHMbHsKc+0kdPlA881uSPR1S1XSmjUg=",
+   "pom": "sha256-9p246bQJHRqqYz8+kT5YNiBL2n34v3kFZH527U8g2C8="
+  },
+  "androidx/room#room-paging-jvm/2.7.0": {
+   "jar": "sha256-sk4d9SMJ87PYtjte4pRxJKSBwNeRneu9A04eH+2PoTg=",
+   "module": "sha256-rEo8iiqO6QHutUnCYUydLpFEqb4MBDcdYn3ENOv5nek=",
+   "pom": "sha256-2TdAJljNPTJti6QlulPwX+gQcqZsH+NbKmvXCHth3fA="
+  },
+  "androidx/room#room-paging/2.7.0": {
+   "module": "sha256-rtb2GsbL168Mo1ojygUDCrc9S04ezPXWrp03gLHRkf0=",
+   "pom": "sha256-G7J547FpfmE4KmYFc34hvstU0xDHClTpuPaqd0ZkhQ0="
+  },
+  "androidx/room#room-runtime-jvm/2.7.0": {
+   "jar": "sha256-REhdvgDmROk7ZMVw7zuAhOJqJezyPTBUcglZlN0SOCw=",
+   "module": "sha256-nEzKxPSjcjzMYYFO6b33cDuWDXx9QFbLIkI0TZhqnVc=",
+   "pom": "sha256-inWvKB1RJ5Er9JyRUbHG8V/HhI8+kvO4U2Q9/itqJKY="
+  },
+  "androidx/room#room-runtime/2.7.0": {
+   "module": "sha256-hFvOPtZrDS3j59zXLIWeCw7+KV7+DStX6f4ptheteWQ=",
+   "pom": "sha256-n/HDkKw80IGMI6ARZ2ubg+Pi3b0bZKRXYfBdABPxGvA="
+  },
+  "androidx/sqlite#sqlite-bundled-jvm/2.5.0": {
+   "jar": "sha256-vXvOYFl1Dj/2KpKNi7z3y2Jwqu8eI5V6reZXcH4a22M=",
+   "module": "sha256-qUqhqRd/wWYOK8t5ITN9U1wTnvDPkvwKzb40pdehXVc=",
+   "pom": "sha256-lcBAf1FDBVMvq24ZjT1ZvEg3O4X4U7nJsgX/xs1hhqs="
+  },
+  "androidx/sqlite#sqlite-bundled/2.5.0": {
+   "module": "sha256-nOptix4yytKlCdma3LnVjI6ejW9BNWyjR80ZZlKp7cA=",
+   "pom": "sha256-QBok46XmeqpSCMY3wQdt4mHi6QATUNdOn8cijtWFSqg="
+  },
+  "androidx/sqlite#sqlite-jvm/2.5.0": {
+   "jar": "sha256-v8KIIfcqgyxHp1bH0JFJvbARcdyw1bcD54Wh0HIu/is=",
+   "module": "sha256-5F90ErgzCNd4k9vb3EM+eU4kJOLOEtX7H/66UEVyTBo=",
+   "pom": "sha256-Tzgy5s4TGAjOulzCcurjzPbF2vFODoY8pvN91PvKkhU="
+  },
+  "androidx/sqlite#sqlite/2.5.0": {
+   "module": "sha256-NplIHJ/Fh59CvG9fIv/8tuXSP3WGLmbwB+/2MdcWl3k=",
+   "pom": "sha256-rT9uj0qsJCjS/sbcmYdgBKmLeI0EEKj0sWmrV4JtVj8="
   },
   "com/android#signflinger/8.6.1": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
@@ -1607,21 +1607,6 @@
    "module": "sha256-ZyhcxKgLPMedn4Gj41fQDEr3EpwEkNJCSKgs1aGBKOA=",
    "pom": "sha256-V5cDmMARYvZ3D8Ax77UJe5s29kuHpiN0jYjzfCB34pw="
   },
-  "com/squareup/moshi#moshi-adapters/1.14.0": {
-   "jar": "sha256-EjBlt/85bpGrB2BdO1Y5bNefn8353GG+bGCh3THxOJE=",
-   "module": "sha256-/Rerzmxk6sa84O0Pewz73c70vgoCVDTMzXEkGp1rrKk=",
-   "pom": "sha256-nPIpkpEiYaOKN42V6aQjzgpwGQ4zXeNDG+4zMckgU3M="
-  },
-  "com/squareup/moshi#moshi-kotlin/1.14.0": {
-   "jar": "sha256-DTGT/Qw6L2C2O7WztVrcqiNdplOosLOBCRwn+Uyq9mQ=",
-   "module": "sha256-6SFxzz5B+Pjh4/xd0+lPl8tBhg9wSovccytFN21Gk5Q=",
-   "pom": "sha256-bQsZmqNJ3l4tk/YZczUBav8xrYnxY86fOxo/ktkSboA="
-  },
-  "com/squareup/moshi#moshi/1.14.0": {
-   "jar": "sha256-NDmywhrErNJQNAMIVKa9B9igN/Lgn5jLE3CJCMhOmxU=",
-   "module": "sha256-EDSH3k437tkI0WFzGltAIxtmJlszFED1EXdiNzO2mKk=",
-   "pom": "sha256-ne0k5l4oIEH/pbMYK/5kqEtzUcS5s3gLzDwpALRNaiA="
-  },
   "com/squareup/okhttp3#okhttp-sse/4.12.0": {
    "jar": "sha256-v/T7yu96rC2RDU/0ba+qTm0V2hJ99rrJchbaRpQ6fUw=",
    "module": "sha256-c+RIzK9gfU9gO4tuZmGHKk/6PCZBGTyLvE1r2h5Ww0I=",
@@ -1641,10 +1626,6 @@
    "module": "sha256-b+wTzzNhYANkv8xoAEr3x2DOrx/Bu8yVh0KuTWHbFRI=",
    "pom": "sha256-ZqiFeYHqbD7IuGE6QJvxLxR5Ze+UmMt6jzcXKMTi2k0="
   },
-  "com/squareup/okio#okio/2.10.0": {
-   "module": "sha256-EcvqvDp2XJqAMkL6ICShGFPrCGXaU2xLBa/c27I0Y3A=",
-   "pom": "sha256-S5YGC20aK5bpDkKtcVitvjRpMWuA/qCBfGwzmT7hzHI="
-  },
   "com/squareup/okio#okio/3.10.2": {
    "module": "sha256-P94fn79yxsMm1eiktTL0/Z/aLdDLFEK8pODHl9FBI4c=",
    "pom": "sha256-7lbAIUoPqfER2nExxVDo3ICvDL9WCVbBzNosZtdQa0E="
@@ -1851,15 +1832,6 @@
    "module": "sha256-DWnrM+1rLvNXs5QDEElR5y0U+B1t5KhGGsnnYRBz7HY=",
    "pom": "sha256-3q0S+EmOKsqGyFJc6YDq7yYwYDejlOImpH3d2SvJxxw="
   },
-  "io/ktor#ktor-client-cio-jvm/3.1.1": {
-   "jar": "sha256-dDJVbk4ARw7sZ/pO6Y83Ql7iu4HPv04jFS+L8x9sCq8=",
-   "module": "sha256-3LiyNZQqm/vjZFORqq7qDD958DLlyqlkq1Rj9rQt38Y=",
-   "pom": "sha256-fLsC2RAvzf+g7Lm2uBon7R4PVBxJmOUtLqzh7zQIqIY="
-  },
-  "io/ktor#ktor-client-cio/3.1.1": {
-   "module": "sha256-EsgbkgLrEbsKkOhzmGXHmeb9e4lwOgmO9viXSXom2Wc=",
-   "pom": "sha256-jSqV2GiEDzMG7cWW/SogrpK9e/tltDFQVX+VpPZWIUw="
-  },
   "io/ktor#ktor-client-content-negotiation-jvm/3.1.1": {
    "jar": "sha256-9fYVfyPmDpqiCpLSsbSW1A6gxQJeB8lveBKmBarupAM=",
    "module": "sha256-SCZUx0znKxyZZCV1RpL2GwyxM4BLizYtuH26ka6y1xY=",
@@ -1950,15 +1922,6 @@
    "module": "sha256-AiZQk2xYwEEStePfJD4zaQDmtyKbCkUl8cn1nIPeeis=",
    "pom": "sha256-GUk3Y9TxFQvCKfqdD8yERJOQw+q8txxc+yRVupmmkWU="
   },
-  "io/ktor#ktor-network-tls-jvm/3.1.1": {
-   "jar": "sha256-K87N/3eov1E/FawiRplE32cJve6V5Y0o55DpEzSYC7w=",
-   "module": "sha256-JigND0U5X8sgwxBJeY7FAkf2mB6alICOC7w7LzzI8o0=",
-   "pom": "sha256-WQG8+v/DW4sdKeEIbF1twG3TDNaZkrRC1YB2amyU5Mk="
-  },
-  "io/ktor#ktor-network-tls/3.1.1": {
-   "module": "sha256-7QDiY7BG27xcHhyySXhhezvE4aU/SdgoooaFrsLwrFs=",
-   "pom": "sha256-SS5pN1pWKwNxPnfyOTVcjIwfrkDjZy3fhpiovscJRf0="
-  },
   "io/ktor#ktor-network/3.1.1": {
    "module": "sha256-gP7XcFwFdzTMk8+cf55cD0lo+nWMqlDjvpH+YrpoL5g=",
    "pom": "sha256-QLSG36c91ynR99yevJNL5z3pJSKFnbKWqE/28gyGw2Y="
@@ -2941,6 +2904,10 @@
    "jar": "sha256-uNOpJXS6HfxJvfIFJW0e3gZkFIyxUKti+qhyteG7RjI=",
    "pom": "sha256-G8hTyAjj0o3D8Gf2Z/ZSSro0YWl6+VJu/et09Ulojdg="
   },
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.1.10": {
+   "jar": "sha256-2obtTzqMiIVZLWuKppH7hge0nzdzyLvQjDsUoxsU0v0=",
+   "pom": "sha256-OZxrMFNXrzLnNKHaSNydMR73ZhVSBR9IHHJPBeTNwBw="
+  },
   "org/jetbrains/kotlin#kotlin-native-utils/2.1.20": {
    "jar": "sha256-pyVic6u53yI1kk2A/dNtZ4tFhGfDB2xmhRxCQ3vdPGY=",
    "pom": "sha256-1Gec6AsERY5fzL1pteMUvxwMFnmH4EOVRv3+z7U+M0Y="
@@ -2949,10 +2916,6 @@
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
    "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/1.7.0": {
-   "jar": "sha256-0iFGBwlXpENgAGg3hzxRtmAslqgZV2tA/avNlbd0B3E=",
-   "pom": "sha256-gPtRITQcSFsys9gFGvvI6X7tWGBqj3hsfHqFbmd/0As="
-  },
   "org/jetbrains/kotlin#kotlin-reflect/1.9.20": {
    "jar": "sha256-SbZvmonVD9KVTC6K6sgOT0iLCgkyKiXvrWJhV2cT3A8=",
    "pom": "sha256-lCtehgLTF+wTZS8cAiIFK7kIF/KM9v6dRxEvCbPo5n0="
@@ -3016,10 +2979,6 @@
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.10": {
    "pom": "sha256-fUtwVHkQZ2s738iSWojztr+yRYLJeEVCgFVEzu9JCpI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
-   "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
-   "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.0": {
    "module": "sha256-K5pa54X4UTqT+M7D9uXgf4sXZvhJezpIfzRBolHWdWM=",
    "pom": "sha256-Sp2nqeUpW9VC1YY8rgNfevnKEB8iXEoIkcPS343CqA0="
@@ -3032,9 +2991,6 @@
    "module": "sha256-lNCtKyMZuFxANRz57nB32hLdOFA5LmzxCj/oFZ+8c/c=",
    "pom": "sha256-1iLjAAVmBil0Qmj6iRKPt97U1C4XTOsIH2f3BWrJqLs="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.0": {
-   "pom": "sha256-36lkSmrluJjuR1ux9X6DC6H3cK7mycFfgRKqOBGAGEo="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
    "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
@@ -3055,12 +3011,6 @@
    "jar": "sha256-L4dvs1tz2YBuyFAHAyZavL1ap8PIH0GiylSoVahkmzQ=",
    "pom": "sha256-6yvOL/52LUQE2Or+lYF3XLxbkLsfl/0xZLpyJRfTvsY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.7.0": {
-   "pom": "sha256-l+G1Or5F8Ti1h5U/UEPjmcOA9VWmIz1VeV567gPQpzE="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.0": {
-   "pom": "sha256-K7bHVRuXx7oCn5hmWC56oZ1jq/1M1T2j/AxGLzq1/CY="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
@@ -3085,11 +3035,6 @@
    "module": "sha256-3Mql0xVHD6s5IFAohru4Xy2myGECxl2cBEEFRO7bIBk=",
    "pom": "sha256-43IWpzLI6Bqf0FtN2JLDDKwMrXtOP9ovlmP0jogHQcA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.24": {
-   "jar": "sha256-hYuQJpbanPWFq52Y/8HCcSJpgoNU3+kQfjcRsISjZGg=",
-   "module": "sha256-8uKmVztbUmXEEtXFgfv46gDGKxC5yS1WdMnpfy8zNbM=",
-   "pom": "sha256-uc6tTCIt7pDHT28BPTFqnlD4EaApMxPDNRrssvfM7V8="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.0.20": {
    "module": "sha256-3AUdwExqGW8tBtDTya8zufErybT+E5rhKQFAUII2tns=",
    "pom": "sha256-Cu6WIJHn3QKIzDykz0qSjFYgcUYCEb+PQXkAkwbmGf4="
@@ -3521,10 +3466,6 @@
    "jar": "sha256-ObJOKXTUdzen28wQKUiyzOcb0wNUEKnRb5gRhQhgtcI=",
    "pom": "sha256-rqEymqts7JmjCCpSzd/IKFTxEyjspEEpGkhMHUCuNCQ="
   },
-  "org/slf4j#slf4j-simple/2.0.16": {
-   "jar": "sha256-7/wyAYZYvqCdHgjH0QYMytRsCGlg9YPQfdf/6cEXKkc=",
-   "pom": "sha256-z2xVMUjop3lRz9oTHSCUgZgf1uLAKntI3G1mBVI83xw="
-  },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 99c0d7209613..091da058f31d 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -79,13 +79,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "animeko";
-  version = "4.8.2";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "open-ani";
     repo = "animeko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y6ox1IgXsnFEU6NY1i3m8Jn+vwjrQpTz6kRKrd2F8SQ=";
+    hash = "sha256-fxnnOczLs88/OWYqHKTrWQyzqnqeODMKfoE3aQweQTc=";
     fetchSubmodules = true;
   };
 
