From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pypdfium2: Fix incorrect hash
Date: Thu, 30 Jan 2025 23:31:43 +0000
Message-ID: <378156.patch.a01e54b03e47@nixpkgs.nixlore.dev>
In-Reply-To: <378156@nixpkgs.nixlore.dev>
References: <378156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378156/commits/a01e54b03e478c8818839446ba5400ed91ffcf0a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdfium2/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 1d1e9a0769b4..8c4bce6f865d 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -9,7 +9,6 @@
   numpy,
   pillow,
   pytestCheckHook,
-  python,
 }:
 
 let
@@ -17,7 +16,7 @@ let
 
   headers = fetchurl {
     url = "https://pdfium.googlesource.com/pdfium/+archive/refs/heads/chromium/${pdfiumVersion}/public.tar.gz";
-    hash = "sha256-vKfs4Jd8LEtA3aTI+DcJMS0VOErq1IR1eThnMlxiER0=";
+    hash = "sha256-RJOhv9v/uI8jYh0hoM7FxGu2lcVV+7BjLkiZW0eX4hk=";
   };
 
   # They demand their own fork of ctypesgen
