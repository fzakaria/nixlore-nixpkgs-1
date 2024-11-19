From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: python3 -> python311
Date: Tue, 19 Nov 2024 18:31:51 +0000
Message-ID: <357355.patch.490a6186ce94@nixpkgs.nixlore.dev>
In-Reply-To: <357355@nixpkgs.nixlore.dev>
References: <357355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357355/commits/490a6186ce94b0e0bc3c1869c6ee9e36a7fe44ed
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bd94a560651..f86f719431eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3666,7 +3666,7 @@ with pkgs;
   };
 
   google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk {
-    python = python3;
+    python = python311;
   };
   google-cloud-sdk-gce = google-cloud-sdk.override {
     python = python3;
