From: "Juul-Mc-Goa" <jules.magois.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mixxx: 2.5.0 -> 2.5.1
Date: Thu, 01 May 2025 12:25:41 +0000
Message-ID: <403296.patch.15dab23a4275@nixpkgs.nixlore.dev>
In-Reply-To: <403296@nixpkgs.nixlore.dev>
References: <403296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403296/commits/15dab23a42759a33cb4288fd17195d5fc09aeab2
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 3c22cdbe3ffe..fd404d0e2b45 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -57,13 +57,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mixxx";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "mixxxdj";
     repo = "mixxx";
-    rev = "9e3f9bfbac5c6fde7c4ee5fed2b550aa62060a95";
-    hash = "sha256-9z4UqmXR/n1CCr1/YzTNl5SdRgbZgN/i1JNfA4TLaXU=";
+    rev = version;
+    hash = "sha256-s66XrcMGgA8KvBDxljg95nbKW1pIv8rJJ+DyxirHwDo=";
   };
 
   nativeBuildInputs = [
