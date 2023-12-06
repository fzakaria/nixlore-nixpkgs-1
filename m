From: "Kevin Tran" <z5164322@unsw.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: add HEIF support
Date: Wed, 06 Dec 2023 02:31:40 +0000
Message-ID: <272396.patch.9987e2e1a227@nixpkgs.nixlore.dev>
In-Reply-To: <272396@nixpkgs.nixlore.dev>
References: <272396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272396/commits/9987e2e1a227205ed0469e49d2186abe5f5631a6
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/digikam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index be714028ec9a..6e1c984e8934 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -32,6 +32,7 @@
 , lcms2
 , lensfun
 , libgphoto2
+, libheif
 , libkipi
 , libksane
 , liblqr1
@@ -97,6 +98,7 @@ mkDerivation rec {
     lcms2
     lensfun
     libgphoto2
+    libheif
     libkipi
     libksane
     liblqr1
