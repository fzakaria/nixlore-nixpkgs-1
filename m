From: "Valentin Bruch" <software@vbruch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamerpresenter: 0.2.5 -> 0.2.6
Date: Fri, 27 Dec 2024 22:47:47 +0000
Message-ID: <368666.patch.3dc1c9932048@nixpkgs.nixlore.dev>
In-Reply-To: <368666@nixpkgs.nixlore.dev>
References: <368666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368666/commits/3dc1c99320480040f1abbe9a425986fcca9834ae
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/stiglers-eponym/BeamerPresenter/blob/main/CHANGELOG.md
---
 pkgs/applications/office/beamerpresenter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index 5bfb8a260b0b..887ded477918 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation rec {
   pname = "beamerpresenter";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "stiglers-eponym";
     repo = "BeamerPresenter";
     rev = "v${version}";
-    hash = "sha256-ofS0KMsn0KG8squIvMPxSCgE/qNK+Kd47psNziLBBoo=";
+    hash = "sha256-sPeWlPkWOPfLAoAC/+T7nyhPqvoaZg6aMOIVLjMqd2k=";
   };
 
   nativeBuildInputs = [
