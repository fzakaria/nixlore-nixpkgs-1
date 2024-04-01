From: "500InternalError" <39024699+500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] asusctl 5.0.7 -> 5.0.10
Date: Mon, 01 Apr 2024 01:43:12 +0000
Message-ID: <300594.patch.9c184a183d41@nixpkgs.nixlore.dev>
In-Reply-To: <300594@nixpkgs.nixlore.dev>
References: <300594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300594/commits/9c184a183d415e99978b8cfea9beb84b8a9f32a6
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/asusctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
index 61aed10c640a..2a8c08d088ee 100644
--- a/pkgs/applications/system/asusctl/default.nix
+++ b/pkgs/applications/system/asusctl/default.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     owner = "asus-linux";
     repo = "asusctl";
     rev = version;
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    hash = "sha256-H8x3nfOFRv9DkbDkFw+LO1tdHiVyU3SzetqED4twPSk=";
   };
 
   cargoHash = "";
