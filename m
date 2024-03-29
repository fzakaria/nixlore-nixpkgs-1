From: "Nicolas Patry" <patry.nicolas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleft : 1.67.4 -> 1.80.1
Date: Fri, 29 Mar 2024 20:34:23 +0000
Message-ID: <300076.patch.a1a38c30efc8@nixpkgs.nixlore.dev>
In-Reply-To: <300076@nixpkgs.nixlore.dev>
References: <300076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300076/commits/a1a38c30efc875f779dccaa7a2e615ea676a8ab8
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://help.okta.com/asa/en-us/content/topics/releasenotes/advanced-server-access-release-notes.htm?cshid=ext-asa-releasenotes
Install instructions: https://help.okta.com/asa/en-us/content/topics/adv_server_access/docs/sft.htm
---
 pkgs/applications/networking/scaleft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/scaleft/default.nix b/pkgs/applications/networking/scaleft/default.nix
index bcfde9f1a005..8a500c5e162f 100644
--- a/pkgs/applications/networking/scaleft/default.nix
+++ b/pkgs/applications/networking/scaleft/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "scaleft";
-  version = "1.67.4";
+  version = "1.80.1";
 
   src =
     fetchurl {
-      url = "http://pkg.scaleft.com/rpm/scaleft-client-tools-${version}-1.x86_64.rpm";
-      sha256 = "kRCShTMKf5qKFth/8H8XHLj12YIVQ9G5f2MvVJRtyDs=";
+      url = "https://dist.scaleft.com/repos/rpm/stable/centos/9/x86_64/1.80.1/scaleft-client-tools-${version}-1.x86_64.rpm";
+      sha256 = "sha256-QrkqAgkplFF6Tp6FWKb2TJaqeOw8ec4zd9pymDP2IyY=";
     };
 
   nativeBuildInputs = [ patchelf rpmextract ];
