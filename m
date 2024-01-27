From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yx: Don't misuse pname
Date: Sat, 27 Jan 2024 22:43:41 +0000
Message-ID: <284353.patch.cbafb3b8b9c6@nixpkgs.nixlore.dev>
In-Reply-To: <284353@nixpkgs.nixlore.dev>
References: <284353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284353/commits/cbafb3b8b9c6cf1d28b7edd6fe318750bd90a87d
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's considered best practice to not overuse references to pname.
---
 pkgs/tools/text/yx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/yx/default.nix b/pkgs/tools/text/yx/default.nix
index 629cf442c48b..b3098fb6dcc4 100644
--- a/pkgs/tools/text/yx/default.nix
+++ b/pkgs/tools/text/yx/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitLab {
     owner = "tomalok";
-    repo = pname;
+    repo = "yx";
     rev = version;
     sha256 = "sha256-oY61V9xP0DwRooabzi0XtaFsQa2GwYbuvxfERXQtYcA=";
   };
