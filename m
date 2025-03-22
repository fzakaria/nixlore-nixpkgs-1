From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] ape: add homepage
Date: Sat, 22 Mar 2025 13:08:58 +0000
Message-ID: <392090.patch.bc6061d07c8c@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/bc6061d07c8cac63d92c2f98f0be990014984707
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
index 64aa654e77d3..e667e71f9d70 100644
--- a/pkgs/applications/misc/ape/default.nix
+++ b/pkgs/applications/misc/ape/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = description;
+    homepage = "https://github.com/Attempto/APE";
     license = license;
     platforms = platforms.unix;
     maintainers = with maintainers; [ yrashk ];
