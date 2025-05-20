From: "sjau" <github.com_2022.02.04_1643985031@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hash when sri hash
Date: Tue, 20 May 2025 18:51:01 +0000
Message-ID: <409152.patch.9e99dd7749f5@nixpkgs.nixlore.dev>
In-Reply-To: <409152@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152/commits/9e99dd7749f515628bdddee0946d57ed5de1bd23
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: yorenapu <reamflomjaisknuk@outlook.com>
---
 pkgs/by-name/ea/easysnap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
index 62a28067a07a..f421846c2914 100644
--- a/pkgs/by-name/ea/easysnap/package.nix
+++ b/pkgs/by-name/ea/easysnap/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "sjau";
     repo = "easysnap";
     rev = "f9b2b65e5469f295bdd9515d464ce709c969c95a";
-    sha256 = "sha256-+1zXypl3fcF2Y/VnLBz+T8Mf94Eu7bqnqoHEjIUpy+U=";
+    hash = "sha256-+1zXypl3fcF2Y/VnLBz+T8Mf94Eu7bqnqoHEjIUpy+U=";
   };
 
   installPhase = ''
