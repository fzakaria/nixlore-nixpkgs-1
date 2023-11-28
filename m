From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zncModules.palaver: 2020-07-18 -> 1.2.2
Date: Tue, 28 Nov 2023 07:18:17 +0000
Message-ID: <270570.patch.8acce5751761@nixpkgs.nixlore.dev>
In-Reply-To: <270570@nixpkgs.nixlore.dev>
References: <270570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270570/commits/8acce57517618d6db16d5ce1d4fb3564085dc7d8
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/modules.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 1620c2878eea..243867335955 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -123,14 +123,14 @@ in
 
   palaver = zncDerivation rec {
     pname = "znc-palaver";
-    version = "2020-07-18";
+    version = "1.2.2";
     module_name = "palaver";
 
     src = fetchFromGitHub {
       owner = "cocodelabs";
       repo = "znc-palaver";
-      rev = "825cb6814d64006ca0f85fec23fa0a8a3a2d14ca";
-      sha256 = "zXWPIxhO5Z2L6f+Hf3vIpEh6V4kjUONWAaKexKLECc8=";
+      rev = version;
+      hash = "sha256-8W3uF1PrLQiEZm7JaFrpqmJLSFioa4F4qlM1J6Zua8U=";
     };
 
     meta = with lib; {
