From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2024-07-05 -> 3.52.1-unstable-2024-08-27
Date: Tue, 27 Aug 2024 21:11:15 +0000
Message-ID: <337802.patch.80ad5d63a16a@nixpkgs.nixlore.dev>
In-Reply-To: <337802@nixpkgs.nixlore.dev>
References: <337802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337802/commits/80ad5d63a16a82248414396cf28b52584a89ff80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/edl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
index 0dfde4a117cb..570fda02d8e5 100644
--- a/pkgs/development/embedded/edl/default.nix
+++ b/pkgs/development/embedded/edl/default.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2024-07-05";
+  version = "3.52.1-unstable-2024-08-27";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "53671740213046bcf875acd2feb1c1d07fb1605c";
+    rev = "d2c585e4ccc066895b71ca9014c1ebb5af316e07";
     fetchSubmodules = true;
-    hash = "sha256-jm5BSnjAuqOa5oHhboruqQJ9BdsyjQic4vbwSNgIneQ=";
+    hash = "sha256-hQturda+iDmH5DVP1CjG526wcggdzTSrW2jqrEzLXtY=";
   };
 
   propagatedBuildInputs = with python3Packages; [
