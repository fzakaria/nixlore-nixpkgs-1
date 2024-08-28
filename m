From: "Coosis" <1159727122@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] codelldb: init at 1.10.0
Date: Wed, 28 Aug 2024 03:13:54 +0000
Message-ID: <337849.patch.cabb74611240@nixpkgs.nixlore.dev>
In-Reply-To: <337849@nixpkgs.nixlore.dev>
References: <337849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337849/commits/cabb7461124093551133e1f5153b6911f3cc6b6d
X-GitHub-Login: Coosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codelldb/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codelldb/package.nix b/pkgs/by-name/co/codelldb/package.nix
index 035c2b3784be..4e64ae123aa3 100644
--- a/pkgs/by-name/co/codelldb/package.nix
+++ b/pkgs/by-name/co/codelldb/package.nix
@@ -43,8 +43,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ unzip ];
 
   src = fetchurl {
-    url = binary.url;
-    sha256 = binary.sha256;
+    inherit (binary) url sha256;
   };
 
   unpackPhase = ''
