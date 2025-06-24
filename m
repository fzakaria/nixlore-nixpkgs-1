From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.lib4package: fix description typo
Date: Tue, 24 Jun 2025 07:21:51 +0000
Message-ID: <419472.patch.00f33e631628@nixpkgs.nixlore.dev>
In-Reply-To: <419472@nixpkgs.nixlore.dev>
References: <419472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419472/commits/00f33e6316283f98ae54b6890aeacd00a3511190
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib4package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lib4package/default.nix b/pkgs/development/python-modules/lib4package/default.nix
index e8d7a3069254..80b75dc97440 100644
--- a/pkgs/development/python-modules/lib4package/default.nix
+++ b/pkgs/development/python-modules/lib4package/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/anthonyharrison/lib4package/releases/tag/${src.tag}";
-    description = "Utility for handling package metadata to include in Software Bill of Materials (SBOMs";
+    description = "Utility for handling package metadata to include in Software Bill of Materials (SBOMs)";
     homepage = "https://github.com/anthonyharrison/lib4package";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ drupol ];
