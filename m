From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] electron_37-bin: 37.1.0 -> 37.2.0
Date: Fri, 11 Jul 2025 10:57:09 +0000
Message-ID: <424286.patch.e59e9d1963db@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/e59e9d1963db935ff343700ab9f4902376e3a4d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.1.0...v37.2.0

(cherry picked from commit d04457483b303b55cc993f64735e692475121b46)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 9ed1ef6e0435..70c437b34b82 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -45,13 +45,13 @@
     },
     "37": {
         "hashes": {
-            "aarch64-darwin": "31c57a288b262d17751e6bb6f3862bfaaa7eb2f0a5dfb17965013538d2ceeeb1",
-            "aarch64-linux": "0aca9ed706f48e1b13c14d9379473c617d906bae8a4ee3a7cc1699ad8feea79b",
-            "armv7l-linux": "88d33b77debc1d7c189350b9ba411bced78328dca86d4d7e805c4322502fc254",
-            "headers": "0wizghk8sbggxjcxyxga20021by5b6a4vdr92nkmaadpishs1ylh",
-            "x86_64-darwin": "78e3c798b65d1e740e92bc2acac56b43aadf803be9fc3de799fd40407548dd83",
-            "x86_64-linux": "c03c227b2ac340e4a4093b7157e3290581bccf798bc3e0a40b280b0083453299"
+            "aarch64-darwin": "4e43432b53a118635048408851130a7065b3cfb193382c0cd755c9f56b2dbf06",
+            "aarch64-linux": "560084caf6c41a9e717c09a83398dec4245726812fb93c2c38f8dc4fb92750cf",
+            "armv7l-linux": "a2a132f8f66486bdc54a8f0b482ed9bb294d6cceea06b5821eaf0b18c8d6f898",
+            "headers": "18w6pjbs29aqvdiscwl55ajvpib63y4q7g7y4q7hy0nr2vvzycja",
+            "x86_64-darwin": "e2d50fb9c6a7ea2a964ddc8fd925cbf9526048d890256983a66ea0a897c94196",
+            "x86_64-linux": "485c4e31fa3507cdde41bf6775ce3aec3f7fb43137cfa0c69a29f81d98b14873"
         },
-        "version": "37.1.0"
+        "version": "37.2.0"
     }
 }
