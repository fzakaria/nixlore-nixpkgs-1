From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formiko: 1.4.3 -> 1.5.0
Date: Sat, 07 Dec 2024 04:04:44 +0000
Message-ID: <362676.patch.6730b6f273f4@nixpkgs.nixlore.dev>
In-Reply-To: <362676@nixpkgs.nixlore.dev>
References: <362676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362676/commits/6730b6f273f4fa04eac7582504f86904af996741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/formiko/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
index 1fa92679f651..93ed26234ee7 100644
--- a/pkgs/applications/editors/formiko/default.nix
+++ b/pkgs/applications/editors/formiko/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonApplication rec {
   pname = "formiko";
-  version = "1.4.3";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "ondratu";
     repo = "formiko";
-    rev = version;
-    sha256 = "0n7w585gbrpn2xcd5n04hivrjarpr2wj260y2kpxpgh93vn52sdi";
+    tag = version;
+    sha256 = "sha256-slfpkckCvxHJ/jlBP7QAhzaf9TAcS6biDQBZcBTyTKI=";
   };
 
   nativeBuildInputs = [
