From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nile: unstable-2023-10-03 -> 1.0.0
Date: Fri, 24 Nov 2023 09:07:35 +0000
Message-ID: <269596.patch.339764a386c6@nixpkgs.nixlore.dev>
In-Reply-To: <269596@nixpkgs.nixlore.dev>
References: <269596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269596/commits/339764a386c60d51dccc9d9be55859dfdfbbb2d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/nile/default.nix b/pkgs/games/nile/default.nix
index e3bf056fc3cf..c09cd6f2c953 100644
--- a/pkgs/games/nile/default.nix
+++ b/pkgs/games/nile/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonApplication rec {
   pname = "nile";
-  version = "unstable-2023-10-03";
+  version = "1.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "nile";
-    rev = "8f7ab2650fc730efc8960b5fcd71421d724a4108";
-    hash = "sha256-Vhjp9JX8VX0PWsvEh5eOhz7vsIEaiCyPNPOjibE8GXo=";
+    rev = "d218c9f93ffeb942eddcf8b4a54bd63eb6142ceb";
+    hash = "sha256-vGDdXGVYKkrHXgKADvKAsmdkNadpqzfp4GORYCboFGY=";
   };
 
   disabled = pythonOlder "3.8";
