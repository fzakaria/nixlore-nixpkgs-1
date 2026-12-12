From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-metrics: 4.2.0 -> 4.3.0
Date: Sat, 12 Dec 2026 01:46:42 +0000
Message-ID: <601124.patch.c8218e312158@nixpkgs.nixlore.dev>
In-Reply-To: <601124@nixpkgs.nixlore.dev>
References: <601124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601124/commits/c8218e312158386cd3832261d0999abe1edc3113
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-metrics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index dd9e9cc98e71..ed4957693088 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyannote-metrics";
-  version = "4.2.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-metrics";
     tag = finalAttrs.version;
-    hash = "sha256-q2ScNFy0D2XZAri5xWPpBmBZswicUOtzIokBAxTuu9M=";
+    hash = "sha256-XmD78mV+K+eRXnKXhsqDv/Xr+/6r6ZGHyXCgHd7mb6A=";
   };
 
   postPatch = ''
