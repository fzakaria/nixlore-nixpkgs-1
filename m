From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] virtualbox: Edit description
Date: Fri, 02 Feb 2024 10:57:17 +0000
Message-ID: <285776.patch.6af492dda0ea@nixpkgs.nixlore.dev>
In-Reply-To: <285776@nixpkgs.nixlore.dev>
References: <285776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285776/commits/6af492dda0eac5268b34065f444192e45923ca30
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c251abe9b45ec5d7883472586d4ca8d54ed28fb0)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 9d5f3d63fedc..6b590182d9e7 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -237,7 +237,7 @@ in stdenv.mkDerivation {
   meta = {
     description = "PC emulator";
     longDescription = ''
-      VirtualBox is a powerful x86 and AMD64/Intel64 virtualization product for enterprise as well as home use.
+      VirtualBox is an x86 and AMD64/Intel64 virtualization product for enterprise and home use.
 
       To install on NixOS, please use the option `virtualisation.virtualbox.host.enable = true`.
       Please also check other options under `virtualisation.virtualbox`.
