From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-spanner: 3.49.1 -> 3.50.0
Date: Tue, 12 Nov 2024 01:34:00 +0000
Message-ID: <355319.patch.771df7da355a@nixpkgs.nixlore.dev>
In-Reply-To: <355319@nixpkgs.nixlore.dev>
References: <355319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355319/commits/771df7da355af00cc81fbebb863716ea15f1cc00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-spanner/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
index da4dbf120eb1..db475845efc3 100644
--- a/pkgs/development/python-modules/google-cloud-spanner/default.nix
+++ b/pkgs/development/python-modules/google-cloud-spanner/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-spanner";
-  version = "3.49.1";
+  version = "3.50.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "googleapis";
     repo = "python-spanner";
     rev = "refs/tags/v${version}";
-    hash = "sha256-KwANiuzVyqsz+KKTqNPM1WftuoMtUXRI8xbIdAzZF+s=";
+    hash = "sha256-bBJoSzlAX/pedCJChWqHkztDGtf+zu5VRRiNjVhuEI8=";
   };
 
   build-system = [ setuptools ];
