From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] temurin-bin: add 25ea sources
Date: Fri, 27 Dec 2024 17:57:30 +0000
Message-ID: <368598.patch.77baa80b9ce4@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598/commits/77baa80b9ce408bc0e8dd064a0d3380fbfc74bf4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/temurin-bin/sources.json        | 120 ++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 107a34419b07..f1bf43602499 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -70,6 +70,22 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "2eb760bf0f861cb5e25a90827ef47e8ed29cc378bb0f9131d5749913f9c51f85",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_aarch64_alpine-linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jdk",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "03e24b6b0a939580af56e4433c08784dd7f4b97a8f196508d917c24774809ce5",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_x64_alpine-linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -150,6 +166,22 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "979933b674631250b063ba7840cbb7b87db441082fc7106926e4bdc5cac0a4d4",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_aarch64_alpine-linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jre",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "003eddb7dd91ab5bb8c9ea8e18647d8dda701c664736f073c10ee7a03c1d6713",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_x64_alpine-linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jre",
           "vmType": "hotspot",
@@ -322,6 +354,34 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "45744f87f31141622686931721a69ec6e1c3374cd32113ad1e2891c5b7b1c71b",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_aarch64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jdk",
+          "powerpc64le": {
+            "build": "23",
+            "sha256": "f708de073e41aef606704b64b2ad4cc36f5ab54f53405f1b9b65fd56ecdf6998",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_ppc64le_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "riscv64": {
+            "build": "23",
+            "sha256": "dceed795b59b56fbfc812803438fe5b547dcbd5a3b791cb8c0a11140722448e3",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_riscv64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "7050b3b22b4d1282e8bea887e9a2f7456ffbf9306b2b9abf5571aa71ee707295",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_x64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "aarch64": {
             "build": "6",
@@ -516,6 +576,34 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "ef3ec6ce53c3bf05fd83bf4856a44e7d758e5d053e6ac7c72001017c6d7dd2f7",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_aarch64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jre",
+          "powerpc64le": {
+            "build": "23",
+            "sha256": "2a16b52ac01c18d9a48a5775526403c7ba8ed15c0e6bab4c144636669c969584",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_ppc64le_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "riscv64": {
+            "build": "23",
+            "sha256": "7268370006e472c98e07d370137538b882a5e0804c21f323e091e2028fb0fa9c",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_riscv64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "16970617333f7a91c53c34589f84d20b3291edf8b42694c3b2cedd1cb4961612",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_x64_linux_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "aarch64": {
             "build": "6",
@@ -634,6 +722,22 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "40f87d0aba79c7976ca778f1415a07747c15863633c2163c3cd33c322e305824",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_aarch64_mac_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jdk",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "998d4f40f64c2891666a9898e01ce65cf64e0a7adedef2cafe257967dfb7cf2d",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jdk_x64_mac_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -726,6 +830,22 @@
             "version": "24.0.0"
           }
         },
+        "openjdk25": {
+          "aarch64": {
+            "build": "23",
+            "sha256": "91ec9b72e288bc9d7227dc82be6e1a45cb65f34d04f20a13cb7a2754c1a00a46",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_aarch64_mac_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          },
+          "packageType": "jre",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "23",
+            "sha256": "0ab9d3f5056a68573ffe4e5b9ce6be1a724a33bfbcd82c6bcebbc59d3b9e2845",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25%2B23-ea-beta/OpenJDK-jre_x64_mac_hotspot_25_23-ea.tar.gz",
+            "version": "25.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jre",
           "vmType": "hotspot",
