From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2024.3.47197 -> 2024.3.48978
Date: Sat, 16 Nov 2024 21:49:08 +0000
Message-ID: <356579.patch.5fd6890d88c4@nixpkgs.nixlore.dev>
In-Reply-To: <356579@nixpkgs.nixlore.dev>
References: <356579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356579/commits/5fd6890d88c462cc14e3fa0663603387a4fa9b64
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/youtrack/package.nix b/pkgs/by-name/yo/youtrack/package.nix
index 358e51f8ab64..bbb2387ab1f4 100644
--- a/pkgs/by-name/yo/youtrack/package.nix
+++ b/pkgs/by-name/yo/youtrack/package.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "youtrack";
-  version = "2024.3.47197";
+  version = "2024.3.48978";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/charisma/youtrack-${finalAttrs.version}.zip";
-    hash = "sha256-/XTZERUPA7AEvWQsnjDXDVVkmiEn+0D8qgQkOzTJFaA=";
+    hash = "sha256-rMHgQQIFJbJpxgWkZ0AUecG9uk5bqd5vRDIgCSaUwjw=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
