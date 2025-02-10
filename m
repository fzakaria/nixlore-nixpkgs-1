From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss_pam_ldapd: 0.9.12 -> 0.9.13
Date: Mon, 10 Feb 2025 00:49:44 +0000
Message-ID: <380770.patch.5e41ff55dea2@nixpkgs.nixlore.dev>
In-Reply-To: <380770@nixpkgs.nixlore.dev>
References: <380770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380770/commits/5e41ff55dea26f625d588a25aa9dace91307b723
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nss_pam_ldapd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nss_pam_ldapd/package.nix b/pkgs/by-name/ns/nss_pam_ldapd/package.nix
index 48ecfec520e9..5d3bb59619e4 100644
--- a/pkgs/by-name/ns/nss_pam_ldapd/package.nix
+++ b/pkgs/by-name/ns/nss_pam_ldapd/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nss-pam-ldapd";
-  version = "0.9.12";
+  version = "0.9.13";
 
   src = fetchurl {
     url = "https://arthurdejong.org/nss-pam-ldapd/${pname}-${version}.tar.gz";
-    sha256 = "sha256-xtZh50aTy/Uxp5BjHKk7c/KR+yPMOUZbCd642iv7DhQ=";
+    sha256 = "sha256-4BeE4Xy1M7tmvQYB4gXnhSY0RcPC33pvkCMqtBMccW0=";
   };
 
   nativeBuildInputs = [
