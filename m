From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s0ix-selftest-tool: 0-unstable-2024-09-22 -> 0-unstable-2025-07-01
Date: Sat, 05 Jul 2025 15:40:42 +0000
Message-ID: <422731.patch.02597e4b6541@nixpkgs.nixlore.dev>
In-Reply-To: <422731@nixpkgs.nixlore.dev>
References: <422731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422731/commits/02597e4b654105d052e2dffe75d4e9705650d198
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s0/s0ix-selftest-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
index 95f2ec060c2a..a5a6071900a6 100644
--- a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
+++ b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "s0ix-selftest-tool";
-  version = "0-unstable-2024-09-22";
+  version = "0-unstable-2025-07-01";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "S0ixSelftestTool";
-    rev = "3af4af2009cb01da43ddae906f671d435494a0dc";
-    hash = "sha256-phQxlbQB3J08tPtcw4vqupVgAT9gsSJxgPT044SMMNk=";
+    rev = "2707d34bf8130feb21e5902efbdecbd2dc915148";
+    hash = "sha256-2quAiVYt6elULJTqMFhnciNWork6ViTWcPTRJQfvu+I=";
   };
 
   # don't use the bundled turbostat binary
