From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jtc: rev -> tag
Date: Thu, 10 Apr 2025 02:04:11 +0000
Message-ID: <397557.patch.561ffe70e044@nixpkgs.nixlore.dev>
In-Reply-To: <397557@nixpkgs.nixlore.dev>
References: <397557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397557/commits/561ffe70e0448dbcaf629ece616a726a51e67892
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jt/jtc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jt/jtc/package.nix b/pkgs/by-name/jt/jtc/package.nix
index 2200ea54331e..b8f0d66e63c6 100644
--- a/pkgs/by-name/jt/jtc/package.nix
+++ b/pkgs/by-name/jt/jtc/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ldn-softdev";
     repo = "jtc";
-    rev = version;
+    tag = version;
     sha256 = "sha256-VATRlOOV4wBInLOm9J0Dp2vhtL5mb0Yxdl/ya0JiqEU=";
   };
 
