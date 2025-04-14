From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] electron_34-bin: 34.5.1 -> 34.5.2
Date: Mon, 14 Apr 2025 14:14:29 +0000
Message-ID: <398574.patch.fcab8ae2d3ca@nixpkgs.nixlore.dev>
In-Reply-To: <398574@nixpkgs.nixlore.dev>
References: <398574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398574/commits/fcab8ae2d3cacabf7fe59df27122148cd5aa97ba
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.5.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.5.1...v34.5.2
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 8e2729108beb..529c6156be6a 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -23,14 +23,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "78411442b5bd2252cf4605b6a44c35ad6a06807d03c63c61726ad7693c6d5893",
-            "aarch64-linux": "4c0d5833faa01cc3a586087b82f719c2fe331515d26bb3fa098dc79bd3ea153f",
-            "armv7l-linux": "7ed517eeaff56960a01fe53fc445e4118135eeb8267d61c37ef9df943dcc35fb",
+            "aarch64-darwin": "26cf72d9032fc99674a8404f6740df0cbba7599943feae82122c8d0b8c5cca43",
+            "aarch64-linux": "6d511e55631bf73d56729dd0798bc23d44aa16a78bc94e912cae465d54b749f7",
+            "armv7l-linux": "f119dbe8d4a3c0dac2683b82713bd8a3e65ab111bff6c2cf75ced2d52b1e00de",
             "headers": "1z70qaping1fxsg9x130zjywcc6pirsnyrk0bg3jiirynpvpp5yq",
-            "x86_64-darwin": "8d4bc5f4495ef952589891b6c70a86d8a9d143a1d4d90d15dd81926639822031",
-            "x86_64-linux": "3ae6f75fa08f5c1bdb7bbcec4dc9cf7d7f53ffcf6a4292e4a482b2ce515505e7"
+            "x86_64-darwin": "6003dfdc608b2b2ef1591659e7360c723e9b446f852030931bb9c66fadb9c4c0",
+            "x86_64-linux": "878c958cda5e2e48de1e5a89203bd2e3031f2dbbb25453fb75a305446eb282d0"
         },
-        "version": "34.5.1"
+        "version": "34.5.2"
     },
     "35": {
         "hashes": {
