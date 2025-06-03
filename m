From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] license-scanner: update changelog entry
Date: Tue, 03 Jun 2025 01:56:54 +0000
Message-ID: <413446.patch.cd23dd203dce@nixpkgs.nixlore.dev>
In-Reply-To: <413446@nixpkgs.nixlore.dev>
References: <413446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413446/commits/cd23dd203dce5217d8acc2d102feff65bb6ee574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license-scanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/license-scanner/package.nix b/pkgs/by-name/li/license-scanner/package.nix
index 60612baadf31..2044b0b33af6 100644
--- a/pkgs/by-name/li/license-scanner/package.nix
+++ b/pkgs/by-name/li/license-scanner/package.nix
@@ -19,10 +19,10 @@ buildGoModule rec {
 
   meta = {
     description = "Utility that provides an API and CLI to identify licenses and legal terms";
-    mainProgram = "license-scanner";
     homepage = "https://github.com/CycloneDX/license-scanner";
-    changelog = "https://github.com/CycloneDX/license-scanner/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/CycloneDX/license-scanner/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "license-scanner";
   };
 }
