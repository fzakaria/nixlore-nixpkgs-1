From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] electron_35-bin: 35.1.5 -> 35.2.0
Date: Wed, 30 Apr 2025 22:09:45 +0000
Message-ID: <403162.patch.dbb7264cdd38@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/dbb7264cdd38ad957dabf9b44462c243f0a83bcf
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.1.5...v35.2.0

(cherry picked from commit f9b8a89d0efe741ce556b95955345324ea8fcafa)
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index cea8e0ea7680..5abdeb94426a 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -100,13 +100,13 @@
     },
     "35": {
         "hashes": {
-            "aarch64-darwin": "c6c3cf63aed986f0a7126c1fb1c3077fcce9ab79d044059a9d413e0fa6c97796",
-            "aarch64-linux": "9c987b7c2eb1fab7088164203fa639878f96354f3ed71cfe6dca83449589d4b4",
-            "armv7l-linux": "261c43e4a2c174753803ac1e1a008408c5911db4c40fa26905decf213edbc814",
+            "aarch64-darwin": "8a8e1cb09ace8eb46164fa6154bc4695f19eba5fe6a8374d1e0b2ba0e177a28c",
+            "aarch64-linux": "c3b5224bbaac7b69890dbf6f69d78ad6dc2622231fa7554e5cf32333623a6d74",
+            "armv7l-linux": "2525cd09e54c4b33f7a9bcb5381716f88a933ee497df5fd465c9f3ceab01b0aa",
             "headers": "1la2xfr8lyvq7dc4mxllj3qksrrwxmz3nc2fnr2h0l08bfn2y1ay",
-            "x86_64-darwin": "efc7adb63ab3a9934ae6c7c433dbbe467fca0154db8e36eff16ee6ed7ac970c3",
-            "x86_64-linux": "c535af79229be495900cf6b3a3ea0c0e76676d49743e68cfa1b9e76f602c62c7"
+            "x86_64-darwin": "022d90656d9b78f53e56329722c7209ed3711af443ccbbbcd50ada5176e72cf0",
+            "x86_64-linux": "c3bc0fefe238e092ab2a26276d6c4bd5d70b85d08d8bb298c5f7499a4456a119"
         },
-        "version": "35.1.5"
+        "version": "35.2.0"
     }
 }
