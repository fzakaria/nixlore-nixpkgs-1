From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaffeine: 2.0.18 -> 2.0.19
Date: Mon, 02 Dec 2024 14:01:29 +0000
Message-ID: <361099.patch.1751934f580e@nixpkgs.nixlore.dev>
In-Reply-To: <361099@nixpkgs.nixlore.dev>
References: <361099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361099/commits/1751934f580ef5fc06286095160f5d9b56ce303a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kaffeine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kaffeine/default.nix b/pkgs/applications/video/kaffeine/default.nix
index c2866e280f12..0dc3ecc66df4 100644
--- a/pkgs/applications/video/kaffeine/default.nix
+++ b/pkgs/applications/video/kaffeine/default.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "kaffeine";
-  version = "2.0.18";
+  version = "2.0.19";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = pname;
     owner = "Multimedia";
     rev = "v${version}";
-    hash = "sha256-FOaS9gkzkHglbsNBNMwjzbHCNQg3Mbf+9so/Vfbaquc=";
+    hash = "sha256-AHyUS2vyeuWFLRXdIoy1sbssDgzz7N957vyf5rWiooI=";
   };
 
   nativeBuildInputs = [
