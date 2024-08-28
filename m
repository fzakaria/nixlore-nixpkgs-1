From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vala-lint: 0-unstable-2023-12-05 -> 0-unstable-2024-08-28
Date: Wed, 28 Aug 2024 18:11:22 +0000
Message-ID: <337991.patch.e20d310ac689@nixpkgs.nixlore.dev>
In-Reply-To: <337991@nixpkgs.nixlore.dev>
References: <337991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337991/commits/e20d310ac68919dfaeaf06ef74ff6a43673389f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vala-lint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/vala-lint/default.nix b/pkgs/development/tools/vala-lint/default.nix
index 8fd63f6e30a3..d47e7c22470a 100644
--- a/pkgs/development/tools/vala-lint/default.nix
+++ b/pkgs/development/tools/vala-lint/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vala-lint";
-  version = "0-unstable-2023-12-05";
+  version = "0-unstable-2024-08-28";
 
   src = fetchFromGitHub {
     owner = "vala-lang";
     repo = "vala-lint";
-    rev = "8ae2bb65fe66458263d94711ae4ddd978faece00";
-    sha256 = "sha256-FZV726ZeNEX4ulEh+IIzwZqpnVRr7IeZb47FV1C7YjU=";
+    rev = "4ed1443c35a8a84445fb59292d539358365d8263";
+    sha256 = "sha256-NPadBrL2g5w95slwDpp7kNXBgLJ9na8Yd/J7zm28SSo=";
   };
 
   nativeBuildInputs = [
