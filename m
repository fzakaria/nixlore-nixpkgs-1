From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sublime4: 4169 -> 4180
Date: Sun, 15 Sep 2024 09:23:58 +0000
Message-ID: <342020.patch.8d009a4cad7d@nixpkgs.nixlore.dev>
In-Reply-To: <342020@nixpkgs.nixlore.dev>
References: <342020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342020/commits/8d009a4cad7d3e3006af41acf6b8a6a20a0f07fd
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index 9bfbbd1c1d69..4746b2c6ebf1 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -5,9 +5,9 @@ let
 in
 {
   sublime4 = common {
-    buildVersion = "4169";
-    x64sha256 = "jk9wKC0QgfhiHDYUcnDhsmgJsBPOUmCkyvQeI54IJJ4=";
-    aarch64sha256 = "/W/xGbE+8gGu1zNh6lERZrfG9Dh9QUGkYiqTzp216JI=";
+    buildVersion = "4180";
+    x64sha256 = "pl42AR4zWF3vx3wPSZkfIP7Oksune5nsbmciyJUv8D4=";
+    aarch64sha256 = "zRg2jfhi+g6iLrMF1TGAYT+QQKSNI1W4Yv1bz9oEXHg=";
   } { };
 
   sublime4-dev = common {
