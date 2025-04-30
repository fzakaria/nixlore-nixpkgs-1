From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] electron_33-bin: 33.4.9 -> 33.4.10
Date: Wed, 30 Apr 2025 22:09:49 +0000
Message-ID: <403162.patch.434dbefb5e5e@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/434dbefb5e5effd191b1ad7c38e33ebf402ca20e
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.9...v33.4.10

(cherry picked from commit d1e293cdf7db1556b90ee2cf18cf8be5072214c3)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 9cc9e97d9fb3..9245bc104359 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -78,14 +78,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "daef5f578fdd274d4a5d662c5ed599e835a35c02ebeeb02df6a81c5488b97b2b",
-            "aarch64-linux": "405f01c3eb4bb054e611c9268e61bfbb46ac3b80f88786d7667a6710029cdb42",
-            "armv7l-linux": "b77649009ec91f4e7281cd4e99d8359da477f491b4f770087be665e6313690a7",
-            "headers": "0gwin292x5ryx41kw0c801b4ipin9q1agnigdv31vcd4y0na2p3s",
-            "x86_64-darwin": "a36a81878c05b10d415323077320e0be0d99581728e565e30cf29aa228ca2dc0",
-            "x86_64-linux": "bdb3ef8f1700ed8a770b108d12a755038e49c6040c62d5396271ca7ccb30e6e5"
+            "aarch64-darwin": "3baba8bb35cd193be1fa7b46c4e0e2191cc345f599894d1e117353a7abdf429c",
+            "aarch64-linux": "436bfb19fc298c852327db5636e28cb1607cb8c2c714b3d289097373bf0cf418",
+            "armv7l-linux": "3944193d4984e983cee5f678e43b957ef760f07d5a8fe34d3f0ac94fbe18c650",
+            "headers": "178h07gjjxdx4kjcwp9ywnwc0qxh5gh70jj07n2xb9cp5whvfn0p",
+            "x86_64-darwin": "ec6bafaac0e422ebf6784c544b2623e8bb0c3c751a333df6a7e7a5ae6a2c8823",
+            "x86_64-linux": "4c49cb0a17e6b74efbf2066fd41a3c1d4a27a476f6b7e45f610a9d41afae2838"
         },
-        "version": "33.4.9"
+        "version": "33.4.10"
     },
     "34": {
         "hashes": {
