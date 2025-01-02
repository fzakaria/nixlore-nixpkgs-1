From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csound: 6.18.1 -> 6.18.1-unstable-2024-07-02
Date: Thu, 02 Jan 2025 15:20:31 +0000
Message-ID: <370273.patch.1331a19b5aac@nixpkgs.nixlore.dev>
In-Reply-To: <370273@nixpkgs.nixlore.dev>
References: <370273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370273/commits/1331a19b5aacbd5a156af57a93bdb6ca9c678e51
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/csound/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
index 207f1201a671..87b7c0dd7ebe 100644
--- a/pkgs/applications/audio/csound/default.nix
+++ b/pkgs/applications/audio/csound/default.nix
@@ -29,15 +29,15 @@
 
 stdenv.mkDerivation rec {
   pname = "csound";
-  version = "6.18.1";
+  version = "6.18.1-unstable-2024-07-02";
 
   hardeningDisable = [ "format" ];
 
   src = fetchFromGitHub {
     owner = "csound";
     repo = "csound";
-    rev = version;
-    sha256 = "sha256-O7s92N54+zIl07eIdK/puoSve/qJ3O01fTh0TP+VdZA=";
+    rev = "2536da284dd70ec7272040cb0763f70ae57123c4";
+    sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
   };
 
   cmakeFlags =
