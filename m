From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.0.7 -> 4.0.8
Date: Sat, 15 Jun 2024 02:40:16 +0000
Message-ID: <319962.patch.60c9ec84e007@nixpkgs.nixlore.dev>
In-Reply-To: <319962@nixpkgs.nixlore.dev>
References: <319962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319962/commits/60c9ec84e007f739a95de5ef54b239149a9c8dd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 69a94efbbd8a..00bc75f71e9b 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.0.7";
+  version = "4.0.8";
   disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "glances";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Vfsco8Wno57aPM7PtwCc/gI+6FnAG3H/t5OAUngDU5o=";
+    hash = "sha256-cCt+KkR17O+dDgYOY1WmhFBpaMHkw4R8QlpYdJt599w=";
   };
 
   # On Darwin this package segfaults due to mismatch of pure and impure
