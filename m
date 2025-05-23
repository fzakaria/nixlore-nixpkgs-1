From: "PolyWolf" <31190026+p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 23 May 2025 07:15:53 +0000
Message-ID: <410064.patch.e03e3dbf67b0@nixpkgs.nixlore.dev>
In-Reply-To: <410064@nixpkgs.nixlore.dev>
References: <410064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410064/commits/e03e3dbf67b0a7b1e09caedc403fbe4137e90a76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit 5fe8749c5151e62f67fbc2f45a9702a6d282d96d)
---
 pkgs/development/python-modules/tracerite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index f728f1d62192..1a590780cdfc 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -23,9 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-rI1MNdYl/P64tUHyB3qV9gfLbGbCVOXnEFoqFTkaqgg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     html5tagger
     setuptools
   ];
