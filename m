From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgit: 2.10 -> 2.11
Date: Mon, 28 Apr 2025 00:51:34 +0000
Message-ID: <402403.patch.2eb87f2b93b4@nixpkgs.nixlore.dev>
In-Reply-To: <402403@nixpkgs.nixlore.dev>
References: <402403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402403/commits/2eb87f2b93b4f2d8a21d51dbb550985b106c2dcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/qgit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/qgit/default.nix b/pkgs/applications/version-management/qgit/default.nix
index db3237991893..444adfbdab90 100644
--- a/pkgs/applications/version-management/qgit/default.nix
+++ b/pkgs/applications/version-management/qgit/default.nix
@@ -8,13 +8,13 @@
 
 mkDerivation rec {
   pname = "qgit";
-  version = "2.10";
+  version = "2.11";
 
   src = fetchFromGitHub {
     owner = "tibirna";
     repo = "qgit";
     rev = "${pname}-${version}";
-    sha256 = "sha256-xM0nroWs4WByc2O469zVeAlzKn6LLr+8WDlEdSjtRYI=";
+    sha256 = "sha256-DmwxOy71mIklLQ7V/qMzi8qCMtKa9nWHlkjEr/9HJIU=";
   };
 
   buildInputs = [ qtbase ];
