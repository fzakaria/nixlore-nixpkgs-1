From: "WespoBull" <33489583+WespoBull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 4.9.1.0 -> 5.2.0.0
Date: Wed, 10 Apr 2024 18:59:09 +0000
Message-ID: <303179.patch.29f30d280b0c@nixpkgs.nixlore.dev>
In-Reply-To: <303179@nixpkgs.nixlore.dev>
References: <303179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303179/commits/29f30d280b0c054e24b9a57d56d6db18a3d27b3d
X-GitHub-Login: WespoBull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index cb97ca672308..6b6ad9d41396 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -27,13 +27,13 @@
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "4.9.1.0";
+  version = "5.2.0.0";
 
   src = fetchFromGitHub {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    sha256 = "sha256-Y1nfY5iP64iSCYwzqxbjZAQNHyj4yVbSudSInm+yJzY=";
+    sha256 = "sha256-zKDze+5nPxDC/dMjQQLJRGw29hRRBjcgbRUmr++5Kow=";
     fetchSubmodules = true;
   };
 
