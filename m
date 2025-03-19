From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/orthanc: minor cleanup
Date: Wed, 19 Mar 2025 19:36:01 +0000
Message-ID: <391361.patch.eb0b7452d69f@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/eb0b7452d69f170a51d1785e09a1baa8b8b0e64a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/orthanc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/orthanc.nix b/nixos/modules/services/misc/orthanc.nix
index 4a5d3876494e..d1a8f97ac006 100644
--- a/nixos/modules/services/misc/orthanc.nix
+++ b/nixos/modules/services/misc/orthanc.nix
@@ -83,7 +83,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.orthanc.settings = options.services.orthanc.settings.default;
+    services.orthanc.settings = opt.settings.default;
 
     systemd.services.orthanc = {
       description = "Orthanc is a lightweight, RESTful DICOM server for healthcare and medical research";
