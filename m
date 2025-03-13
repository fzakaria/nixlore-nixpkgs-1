From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] electron_34-bin: 34.3.1 -> 34.3.2
Date: Thu, 13 Mar 2025 03:18:47 +0000
Message-ID: <389421.patch.f40407590891@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/f4040759089143556fcfb79603d54c3aa89c9380
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.1...v34.3.2
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index ac81150d0bc6..c37e344c5c06 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -23,13 +23,13 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "bde854ae98f40e512c34e15cd76e21f65ba030e507166dabeaaaaa614407980e",
-            "aarch64-linux": "d040363fa746cabdd2b63b586bfff7602a4d4e98eff9bab36e62caf733e2f2a2",
-            "armv7l-linux": "b71087c3485d42c45adc30e568eefa09aa0cd2781bf681fa62d3a544b1be9f02",
-            "headers": "0jhxh21hpz4g0mkfsxx9fr9qmc5nwaqrw1afqh76fnhdsz12fxsj",
-            "x86_64-darwin": "ec00ddc079f54f2bdd991935b34f7d0601816b902edb24caa4abebb3392e4033",
-            "x86_64-linux": "42629b67a5a119d6e352ad6aabdf16c212a7010ff905e050d34741178f435c73"
+            "aarch64-darwin": "2a4aa7e8fa30f229e465ebd18d3e4722e2b41529dc51a68a954d333a7e556ffe",
+            "aarch64-linux": "774e4ccb39d553e5487994a9f8c60774a90f08cdb049ff65f3963fc27c969ff2",
+            "armv7l-linux": "73ae92c8fffb351d3a455569cf57ce9a3f676f42bf61939c613c607fe0fc3bfb",
+            "headers": "0qzvyqr3jy5bkfv9rwngqjad0gbq1f399d077y4vad5i0mrpqn61",
+            "x86_64-darwin": "23938c62257a65a863ed7aa7c7966ba5f257a7d3dc16c78293e826962cc39c5c",
+            "x86_64-linux": "7b74c0c4fae82e27c7e9cbca13e9763e046113dba8737d3e27de9a0b300ac87e"
         },
-        "version": "34.3.1"
+        "version": "34.3.2"
     }
 }
