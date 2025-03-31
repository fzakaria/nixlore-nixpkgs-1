From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] electron_34-bin: 34.3.3 -> 34.3.4
Date: Mon, 31 Mar 2025 19:08:58 +0000
Message-ID: <394984.patch.3a56b147eeb3@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/3a56b147eeb3a8e8f05729a13b838ca9787e1828
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.3...v34.3.4
- Fixes CVE-2025-1920

(cherry picked from commit 64137d69fb6d0921d41396420f34f932ab12221d)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 0d67e0e62aaa..b0d011f500d8 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -89,14 +89,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "dab1531dc858b2f8b888182bc62272b4d7d40dc53cee97454779f37e1803acb3",
-            "aarch64-linux": "26c5509e785b4e3117f9430e6b52ad1cb8c7dc83a3b7c7ad4b593c724fc334f2",
-            "armv7l-linux": "26f50b1ef9bfb572fea3af20cdebae01112aaff69cf0933602d2c33de1a5e71a",
-            "headers": "0a41rnr2fbhrqgxzhglvm3xxznhh01zhl92qmdz2r9kj352lm4bl",
-            "x86_64-darwin": "c515f2b65af0f2c0fd08c478e26801061a14d17decdb5dd40ed7a36fd03e0ff4",
-            "x86_64-linux": "7ddd7e64846d72f90f62c4af29ce7930859b7d2ffac256c156e5bfa36f9e9b39"
+            "aarch64-darwin": "4ec82228e960df71a92a21a637b262c9e4686327f321a989f1f2399224fdf560",
+            "aarch64-linux": "f67c92e78e42be738f769ee08b4f5f2c397d94eb1631e21025a96bb93d874d21",
+            "armv7l-linux": "bdf5492b3c3fb86a719a9e10a3fc2537f5d1fa585e263fc168f932f267201bcc",
+            "headers": "1jr209irda0d06w8jwq6lrkadkbbjdq21583s9xvcjafw26cf8dn",
+            "x86_64-darwin": "6c41a7206ad90d703d8f832507bd037adde71c8a44cae2408d96315270b59648",
+            "x86_64-linux": "c2fcfd338300de8c0f38931a7e956d7cea1dcde640ca60490f4a45b986ff368a"
         },
-        "version": "34.3.3"
+        "version": "34.3.4"
     },
     "35": {
         "hashes": {
