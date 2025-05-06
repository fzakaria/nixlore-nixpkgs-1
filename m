From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyrun: 0-unstable-2025-04-04 -> 0-unstable-2025-04-29
Date: Tue, 06 May 2025 10:55:49 +0000
Message-ID: <404611.patch.7031e7e01dae@nixpkgs.nixlore.dev>
In-Reply-To: <404611@nixpkgs.nixlore.dev>
References: <404611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404611/commits/7031e7e01dae898ac4cc4eb6de7e0ecce0b5de8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 9b22ba61467a..232cb1c23748 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "anyrun";
-  version = "0-unstable-2025-04-04";
+  version = "0-unstable-2025-04-29";
 
   src = fetchFromGitHub {
     owner = "kirottu";
     repo = "anyrun";
-    rev = "786f539d69d5abcefa68978dbaa964ac14536a00";
-    hash = "sha256-f+oXT9b3xuBDmm4v4nDqJvlHabxxZRB6+pay4Ub/NvA=";
+    rev = "005333a60c03cf58e0a59b03e76989441276e88b";
+    hash = "sha256-0zJs4J4w1jG83hByNJ+WxANHW7sLzMdvA408LDCCnTY=";
   };
 
   useFetchCargoVendor = true;
