From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: 4.9.1.0 -> 5.2.1.0
Date: Thu, 02 May 2024 22:56:42 +0000
Message-ID: <308640.patch.4c335f1a1d91@nixpkgs.nixlore.dev>
In-Reply-To: <308640@nixpkgs.nixlore.dev>
References: <308640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308640/commits/4c335f1a1d918310e07ae71751ab7cf2cb47b614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index cb97ca672308..3fa31dfff030 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -27,13 +27,13 @@
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "4.9.1.0";
+  version = "5.2.1.0";
 
   src = fetchFromGitHub {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    sha256 = "sha256-Y1nfY5iP64iSCYwzqxbjZAQNHyj4yVbSudSInm+yJzY=";
+    sha256 = "sha256-f4vrMCU9zOBrgAc4cKNutUjs6TMq/kudeaOhXAMjM9s=";
     fetchSubmodules = true;
   };
 
