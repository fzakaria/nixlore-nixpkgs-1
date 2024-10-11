From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urdfdom: 4.0.0 -> 4.0.1
Date: Fri, 11 Oct 2024 20:19:44 +0000
Message-ID: <347983.patch.08f105bf9bf6@nixpkgs.nixlore.dev>
In-Reply-To: <347983@nixpkgs.nixlore.dev>
References: <347983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347983/commits/08f105bf9bf6d54e9b6237fbba1773b3e10b0a09
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/urdfdom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/urdfdom/default.nix b/pkgs/development/libraries/urdfdom/default.nix
index f26162ac8c83..23be7f7041c6 100644
--- a/pkgs/development/libraries/urdfdom/default.nix
+++ b/pkgs/development/libraries/urdfdom/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "urdfdom";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "ros";
     repo = pname;
     rev = version;
-    hash = "sha256-t1ff5aRHE7LuQdCXuooWPDUgPWjyYyQmQUB1RJmte1w=";
+    hash = "sha256-IJdygkIC3efhUAjOywWIS/bmkMP//x4wI3fQfCX0gcQ=";
   };
 
   patches = [
