From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mplhep: 0.3.51 -> 0.3.52
Date: Fri, 13 Sep 2024 20:21:17 +0000
Message-ID: <341660.patch.7962944072a9@nixpkgs.nixlore.dev>
In-Reply-To: <341660@nixpkgs.nixlore.dev>
References: <341660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341660/commits/7962944072a9882d34765944a3cf21f75f32ae7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplhep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
index 49a7ccd5db2a..36480a05393e 100644
--- a/pkgs/development/python-modules/mplhep/default.nix
+++ b/pkgs/development/python-modules/mplhep/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "mplhep";
-  version = "0.3.51";
+  version = "0.3.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "mplhep";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5uXqBifJNWznXX4l5G79DLvD6VdD8xRBwZJbzp1+HP8=";
+    hash = "sha256-fcc/DG4irTvAOjCGAW7hW96z0yJNSvcpanfDGN9H9XI=";
   };
 
   build-system = [
