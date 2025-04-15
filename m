From: "Stefan Mayrhofer" <stefan.mayrhofer@dfm-notlicht.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuitka: 2.2.3 -> 2.6.9
Date: Tue, 15 Apr 2025 13:40:09 +0000
Message-ID: <398866.patch.f3fed0056237@nixpkgs.nixlore.dev>
In-Reply-To: <398866@nixpkgs.nixlore.dev>
References: <398866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398866/commits/f3fed00562375cfae3c3a37921da85ae53a33690
X-GitHub-Login: Stefichen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nuitka to version 2.6.9
---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 45e7fa77eb03..6410beb3aa20 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "2.2.3";
+  version = "2.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     rev = version;
-    hash = "sha256-nKdCMgA92v9VsSgfktXDbSh3DyKsGlcTjpn0Y7u4rxU=";
+    hash = "sha256-QKJAMDVXO78VQ0P+nuuQ4dxCKEJLtcqCinJYs018rTA=";
   };
 
   build-system = [
