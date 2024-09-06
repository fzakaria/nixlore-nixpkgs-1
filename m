From: "Lin" <lin@favela.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-mail 5.2.2 -> 5.2.3
Date: Fri, 06 Sep 2024 00:37:06 +0000
Message-ID: <339935.patch.2fca23b99ef3@nixpkgs.nixlore.dev>
In-Reply-To: <339935@nixpkgs.nixlore.dev>
References: <339935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339935/commits/2fca23b99ef3e532bef6d9aa3b0ad63fdab6866c
X-GitHub-Login: fnxln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/electron-mail/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/electron-mail/default.nix b/pkgs/applications/networking/mailreaders/electron-mail/default.nix
index d7c971c66a5d..22e7200277f9 100644
--- a/pkgs/applications/networking/mailreaders/electron-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/electron-mail/default.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "electron-mail";
-  version = "5.2.2";
+  version = "5.2.3";
 
   src = fetchurl {
     url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
-    sha256 = "sha256-bGqTPP+djpr+RFS6X7jUlSbxl7UDUaZLWQ3D/R76zEI=";
+    sha256 = "sha256-ajekPPRgprYNWE2osAXe46qVjnxXzkXa+MkWiNYJ5Fc=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
