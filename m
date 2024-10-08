From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemacs: 6.1.1b -> 6.3.2
Date: Tue, 08 Oct 2024 18:56:46 +0000
Message-ID: <347325.patch.d0cae5de5cd4@nixpkgs.nixlore.dev>
In-Reply-To: <347325@nixpkgs.nixlore.dev>
References: <347325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347325/commits/d0cae5de5cd4cb499331309d0c9528d7d92fc197
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qemacs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
index 67f8f6825aa0..46ecfa025959 100644
--- a/pkgs/applications/editors/qemacs/default.nix
+++ b/pkgs/applications/editors/qemacs/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qemacs";
-  version = "6.1.1b";
+  version = "6.3.2";
 
   src = fetchFromGitHub {
     owner = "qemacs";
     repo = "qemacs";
-    rev = "06b3d373bbcc52b51ccb438bf3cab38a49492ff0";
-    hash = "sha256-Z4BbA8W3bYdw+cHgI24r55OP1Olr3GwKLlfRxjy45i8=";
+    rev = "0e90c181078f3d85d0d44d985d541184223668e1";
+    hash = "sha256-3kq89CoUi9ocR0q2SqYF8S/xNgBpInC4f2d/dJg/nEM=";
   };
 
   postPatch = ''
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://bellard.org/qemacs/";
     description = "Very small but powerful UNIX editor";
-    license = licenses.lgpl2Only;
+    license = licenses.mit;
     maintainers = with maintainers; [ iblech ];
   };
 }
