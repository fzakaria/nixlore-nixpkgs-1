From: "Niclas Thall" <niclas.thall@einride.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 4.3 -> 4.4
Date: Tue, 11 Jun 2024 23:07:52 +0000
Message-ID: <319158.patch.8b887c7f2709@nixpkgs.nixlore.dev>
In-Reply-To: <319158@nixpkgs.nixlore.dev>
References: <319158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319158/commits/8b887c7f2709112809efd072b71d036a2015d03b
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/hypnotix/compare/4.3...4.4
---
 pkgs/applications/video/hypnotix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
index a3b1e25de48c..e164666e85f1 100644
--- a/pkgs/applications/video/hypnotix/default.nix
+++ b/pkgs/applications/video/hypnotix/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hypnotix";
-  version = "4.3";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     rev = version;
-    hash = "sha256-nmldOziye+bSi8CA9TL0f3EKEKTeXRk3HFzf4ksE9oE=";
+    hash = "sha256-SGKa3yo3iEDAjsvfa6dBfM7sAnBVr0pB6zLKQb6e4Ys=";
   };
 
   patches = [
