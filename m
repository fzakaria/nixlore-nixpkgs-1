From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2: unstable-2023-10-10 -> unstable-2025-03-14
Date: Thu, 24 Apr 2025 08:38:29 +0000
Message-ID: <401354.patch.4e9b18b85b16@nixpkgs.nixlore.dev>
In-Reply-To: <401354@nixpkgs.nixlore.dev>
References: <401354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401354/commits/4e9b18b85b164eb19361fdcefed557ecf263fd80
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/n2/n2/package.nix b/pkgs/by-name/n2/n2/package.nix
index a5ee26abfe02..3e581b5cfcbd 100644
--- a/pkgs/by-name/n2/n2/package.nix
+++ b/pkgs/by-name/n2/n2/package.nix
@@ -6,24 +6,24 @@
 
 rustPlatform.buildRustPackage {
   pname = "n2";
-  version = "unstable-2023-10-10";
+  version = "unstable-2025-03-14";
 
   src = fetchFromGitHub {
     owner = "evmar";
     repo = "n2";
-    rev = "90041c1f010d27464e3b18e38440ed9855ea62ef";
-    hash = "sha256-svJPcriSrqloJlr7pIp/k84O712l4ZEPlSr58GPANXY=";
+    rev = "d67d508c389ac2e6961c6f84cd668f05ec7dc7b7";
+    hash = "sha256-eWcN/iK/ToufABi4+hIyWetp2I94Vy4INHb4r6fw+TY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-bVvtTsaLnsmfzv2wMFx81a2ef91pj8XGtXhj8X9WFlc=";
+  cargoHash = "sha256-LTgAaTQXW0XEbe+WS47pqSb+eU7FqjdTSO2++C3J5aM=";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/evmar/n2";
     description = "Ninja compatible build system";
     mainProgram = "n2";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
   };
 }
