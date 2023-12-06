From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] advcpmv: 0.9-9.3 -> 0.9-9.4
Date: Wed, 06 Dec 2023 19:42:16 +0000
Message-ID: <272535.patch.4fb8db4b03e4@nixpkgs.nixlore.dev>
In-Reply-To: <272535@nixpkgs.nixlore.dev>
References: <272535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272535/commits/4fb8db4b03e4999dd8aa1b99f107b32caf6b1d8b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/advcpmv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/advcpmv/package.nix b/pkgs/by-name/ad/advcpmv/package.nix
index 5f9dd17f3539..ba4caea99cd3 100644
--- a/pkgs/by-name/ad/advcpmv/package.nix
+++ b/pkgs/by-name/ad/advcpmv/package.nix
@@ -6,7 +6,7 @@ let
   advcpmv-data = {
     pname = "advcpmv";
     patch-version = "0.9";
-    coreutils-version = "9.3";
+    coreutils-version = "9.4";
     version = "${advcpmv-data.patch-version}-${advcpmv-data.coreutils-version}";
     src = fetchFromGitHub {
       owner = "jarun";
