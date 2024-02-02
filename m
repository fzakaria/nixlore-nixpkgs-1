From: "Aroun" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] virtualbox: add pointer to related nix options
Date: Fri, 02 Feb 2024 10:57:16 +0000
Message-ID: <285776.patch.70d8c33e205f@nixpkgs.nixlore.dev>
In-Reply-To: <285776@nixpkgs.nixlore.dev>
References: <285776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285776/commits/70d8c33e205f452aa4f69e2d8ccf4b8f0eb01ed6
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91a1291d2b767aab6d14ef8fb0d38b098da3ea6e)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index ebdf09fd8379..9d5f3d63fedc 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -236,6 +236,12 @@ in stdenv.mkDerivation {
 
   meta = {
     description = "PC emulator";
+    longDescription = ''
+      VirtualBox is a powerful x86 and AMD64/Intel64 virtualization product for enterprise as well as home use.
+
+      To install on NixOS, please use the option `virtualisation.virtualbox.host.enable = true`.
+      Please also check other options under `virtualisation.virtualbox`.
+    '';
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryNativeCode
