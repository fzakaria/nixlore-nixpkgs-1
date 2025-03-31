From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] electron_34-bin: 34.3.4 -> 34.4.1
Date: Mon, 31 Mar 2025 19:09:04 +0000
Message-ID: <394984.patch.bd2b19ab63f7@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/bd2b19ab63f7d57cc05b4caed973ae5cbb299bee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.4...v34.4.1
- Fixes CVE-2025-2783

(cherry picked from commit bf664fe5289e18450e8cded3e357f0287f5c02f1)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index b6ac7f447942..4875aa28a03f 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -89,14 +89,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "4ec82228e960df71a92a21a637b262c9e4686327f321a989f1f2399224fdf560",
-            "aarch64-linux": "f67c92e78e42be738f769ee08b4f5f2c397d94eb1631e21025a96bb93d874d21",
-            "armv7l-linux": "bdf5492b3c3fb86a719a9e10a3fc2537f5d1fa585e263fc168f932f267201bcc",
-            "headers": "1jr209irda0d06w8jwq6lrkadkbbjdq21583s9xvcjafw26cf8dn",
-            "x86_64-darwin": "6c41a7206ad90d703d8f832507bd037adde71c8a44cae2408d96315270b59648",
-            "x86_64-linux": "c2fcfd338300de8c0f38931a7e956d7cea1dcde640ca60490f4a45b986ff368a"
+            "aarch64-darwin": "5a142772493b25ad22dda774a1d4da78887024adae8e83b0e74ad0ba64a7f55a",
+            "aarch64-linux": "d22f1778894393414d7da01aa3f85d6f11f2cb5a5c7623d9d8339bcd824df4cb",
+            "armv7l-linux": "29af72e24c74da70c85bfdce1ed6492b7efbe85f88cfb3da642844b51e5d7259",
+            "headers": "175n6wkz5gyj7plbjbcd6nkhbc108i2ng8ms2wvjya042mshzlqi",
+            "x86_64-darwin": "618156b4c923adcc2bf3d0a81d82dc874f27129893b7b3c349d0ca13651619e8",
+            "x86_64-linux": "18ebcf0d2b681e273eb003ea0d77bb4fb91ed891f39778ad9c22b41972ed1975"
         },
-        "version": "34.3.4"
+        "version": "34.4.1"
     },
     "35": {
         "hashes": {
