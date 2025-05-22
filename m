From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softether: 4.41-9782-beta -> 4.44-9807-rtm
Date: Thu, 22 May 2025 22:55:15 +0000
Message-ID: <409940.patch.3be419965d9a@nixpkgs.nixlore.dev>
In-Reply-To: <409940@nixpkgs.nixlore.dev>
References: <409940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409940/commits/3be419965d9adc8156a405191f1997375720a3b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
index 46afca4d89e5..e01d86549033 100644
--- a/pkgs/by-name/so/softether/package.nix
+++ b/pkgs/by-name/so/softether/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "softether";
-  version = "4.41-9782-beta";
+  version = "4.44-9807-rtm";
 
   src = fetchFromGitHub {
     owner = "SoftEtherVPN";
     repo = "SoftEtherVPN_Stable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvN5hlfAtE+gWm0s/TY/Lp53By5SDHyQIvvDutRnDNQ=";
+    hash = "sha256-roi5M/YmSBH44pRPSVZcADIHDbSpAfASiPbTdijisUM=";
   };
 
   buildInputs = [
