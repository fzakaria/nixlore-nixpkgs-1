From: "Tomkoid" <tomkoid@tomkoid.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdhtml: 0.3.1 -> 1.0
Date: Fri, 08 Dec 2023 16:07:06 +0000
Message-ID: <272945.patch.3cf1334510de@nixpkgs.nixlore.dev>
In-Reply-To: <272945@nixpkgs.nixlore.dev>
References: <272945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272945/commits/3cf1334510de69a4c2ceb360b57fa6c9821c6c22
X-GitHub-Login: tomkoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdhtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mdhtml/default.nix b/pkgs/tools/text/mdhtml/default.nix
index 4c9f6e5da28b..4c68eb32d9dd 100644
--- a/pkgs/tools/text/mdhtml/default.nix
+++ b/pkgs/tools/text/mdhtml/default.nix
@@ -5,14 +5,14 @@
 
 buildGoModule rec {
   pname = "mdhtml";
-  version = "0.3.1";
+  version = "1.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "Tomkoid";
     repo = pname;
     rev = version;
-    hash = "sha256-ISZUadJZOWwUygLnGYvuMUNCmTNGZLYq+q/FeK++kWE=";
+    hash = "sha256-Fv5XpWA2ebqXdA+46gZQouuZ3XxH4WDj/W6xJ0ETg8E=";
   };
 
   vendorHash = null;
