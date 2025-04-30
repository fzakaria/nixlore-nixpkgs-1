From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdocumentview: 0.3.0 -> 0.3.0.1
Date: Wed, 30 Apr 2025 12:50:52 +0000
Message-ID: <403041.patch.034802a5fef2@nixpkgs.nixlore.dev>
In-Reply-To: <403041@nixpkgs.nixlore.dev>
References: <403041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403041/commits/034802a5fef24f05b3db24325af3ea93592e0583
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdocumentview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdocumentview/package.nix b/pkgs/by-name/qd/qdocumentview/package.nix
index ff6c6934942a..fc72f319be25 100644
--- a/pkgs/by-name/qd/qdocumentview/package.nix
+++ b/pkgs/by-name/qd/qdocumentview/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdocumentview";
-  version = "0.3.0";
+  version = "0.3.0.1";
 
   src = fetchFromGitLab {
     owner = "extraqt";
     repo = "qdocumentview";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fGm19Bl3lSvMhau2jByZTTThwfWnsrm/Xx82J6ZJcVo=";
+    hash = "sha256-z5Z43fo6oemGBn5Gfmx5ndeOva+qSH6mwkUWClylChA=";
   };
 
   nativeBuildInputs = [
