From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! sgx-ssl: 2.16 -> 3.0_Rev2
Date: Fri, 15 Dec 2023 13:35:21 +0000
Message-ID: <274462.patch.644aeb737a66@nixpkgs.nixlore.dev>
In-Reply-To: <274462@nixpkgs.nixlore.dev>
References: <274462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274462/commits/644aeb737a66b3fb009db9df09fca07dd6353365
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/ssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx/ssl/default.nix b/pkgs/os-specific/linux/sgx/ssl/default.nix
index a7e5fb3a836a..b82a86489e51 100644
--- a/pkgs/os-specific/linux/sgx/ssl/default.nix
+++ b/pkgs/os-specific/linux/sgx/ssl/default.nix
@@ -12,7 +12,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "sgx-ssl" + lib.optionalString debug "-debug";
-  version = "${sgxVersion}_${openssl_3_0.version}";
+  version = "${version}_${openssl_3_0.version}";
 
   src = fetchFromGitHub {
     owner = "intel";
