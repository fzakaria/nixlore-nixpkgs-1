From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mindustry: update dependencies after changes to gradle build support
Date: Tue, 18 Feb 2025 14:17:24 +0000
Message-ID: <383115.patch.6b97e627d326@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115/commits/6b97e627d326093183397a9cfb2278108d025f4f
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/deps.json | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/mi/mindustry/deps.json b/pkgs/by-name/mi/mindustry/deps.json
index eca1452addf7..aee94288265c 100644
--- a/pkgs/by-name/mi/mindustry/deps.json
+++ b/pkgs/by-name/mi/mindustry/deps.json
@@ -109,6 +109,24 @@
    "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
   },
+  "com/mobidevelop/robovm#robovm-cocoatouch/2.3.19": {
+   "jar": "sha256-MzL/BVRVj9OX9srPtETdRnu6TNLlcWYrRqmwCniNEbE=",
+   "pom": "sha256-34/5PQpo7Frvb/oYiN/qNJjDUhnfA/ZDsR8Abl5avIE="
+  },
+  "com/mobidevelop/robovm#robovm-compiler-parent/2.3.19": {
+   "pom": "sha256-d1foZZrj7unVxDucbULdegtpt5GiFM/d9ImD5RLq0ck="
+  },
+  "com/mobidevelop/robovm#robovm-objc/2.3.19": {
+   "jar": "sha256-JB+9I88rmYqI0eiAo6cEGuAM0vkPtKTIsWBpCaK/c68=",
+   "pom": "sha256-X9QCf+vyW3Hce1zRPKe+/L69wltqFIu8OdBhEzMkPkc="
+  },
+  "com/mobidevelop/robovm#robovm-parent/2.3.19": {
+   "pom": "sha256-Cp0xGgBOmb87gCs2EZxoVEV08GbyP+/69GwV4Cu5za4="
+  },
+  "com/mobidevelop/robovm#robovm-rt/2.3.19": {
+   "jar": "sha256-Rt6LAMDwERIIjTqVxx4op/zwrPU08IJkMLgsFG2yahg=",
+   "pom": "sha256-zg/I7a4XJYD3omYV7hiQRZNG6HYSIS9uBIg0o1HhUFA="
+  },
   "com/squareup#javapoet/1.12.1": {
    "jar": "sha256-g/D9S66+w78p7jrSwCSzBl3e+CWlqin33PXBifn6KWI=",
    "pom": "sha256-pxrD2PJ8ua0yyHtdiVnyLWca60YMejVdCfV35MV+TF8="
@@ -117,6 +135,10 @@
    "jar": "sha256-6wi1cOQI1GRnBecKlJYU1DnqKxFFXxZSqwMw3olU2rk=",
    "pom": "sha256-heZgcmDbvbXoXxmIhAsNmsS+kRnd6QobrKjqd1ZGQVo="
   },
+  "junit#junit/4.11": {
+   "jar": "sha256-kKjhYD7spI5+h586+8lWBxUyKYXzmidPb2BwtD+dBv4=",
+   "pom": "sha256-GK2LCunmWpGV0E4lQn3+i1gXWrza6HWlpAau44vd+yY="
+  },
   "net/java/dev/jna#jna/5.6.0": {
    "jar": "sha256-VVfiNaiqL5dm1dxgnWeUjyqIMsLXls6p7x1svgs7fq8=",
    "pom": "sha256-X+gbAlWXjyRhbTexBgi3lJil8wc+HZsgONhzaoMfJgg="
@@ -129,6 +151,13 @@
    "jar": "sha256-AVIkpLHcbebaBTJz1Np9Oc/qIOYwOBafxFrA0dycWTg=",
    "pom": "sha256-zy4MkNj3V0VfSiWOpglzkFNmO9XaannZvVP5NaR955w="
   },
+  "org/hamcrest#hamcrest-core/1.3": {
+   "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
+   "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
+  },
+  "org/hamcrest#hamcrest-parent/1.3": {
+   "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
+  },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
