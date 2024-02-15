From: "Alex Kretzschmar" <alexktz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] whitespace
Date: Thu, 15 Feb 2024 22:19:27 +0000
Message-ID: <289152.patch.18acd5a96ec1@nixpkgs.nixlore.dev>
In-Reply-To: <289152@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152/commits/18acd5a96ec11d70095885ba0deebdd382074bb1
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/figurine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/figurine/default.nix b/pkgs/tools/text/figurine/default.nix
index 4bbebbaa0b43..e26bb6617234 100644
--- a/pkgs/tools/text/figurine/default.nix
+++ b/pkgs/tools/text/figurine/default.nix
@@ -19,7 +19,7 @@ buildGoModule {
   };
 
   vendorSha256 = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
-  
+
   meta = with lib; {
     homepage = "https://github.com/arsham/figurine";
     description = "Print your name in style";
