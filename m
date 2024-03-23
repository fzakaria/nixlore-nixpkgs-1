From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ea/eapmd5pass/package.nix
Date: Sat, 23 Mar 2024 19:02:39 +0000
Message-ID: <298424.patch.36cce933141b@nixpkgs.nixlore.dev>
In-Reply-To: <298424@nixpkgs.nixlore.dev>
References: <298424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298424/commits/36cce933141b36816f761da7c7c7085e4761f7a5
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ea/eapmd5pass/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/eapmd5pass/package.nix b/pkgs/by-name/ea/eapmd5pass/package.nix
index fa3a7fe1effe..4fcd480d307c 100644
--- a/pkgs/by-name/ea/eapmd5pass/package.nix
+++ b/pkgs/by-name/ea/eapmd5pass/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-DYoily2dX/mbDFpQivGZZ/JMTIblooMzeoMw19w1Ky4=";
   };
 
-  nativeBuildInputs = [
+  buildInputs = [
     openssl_1_1
     libpcap
   ];
