From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-cli: add agilesteel as maintainer
Date: Wed, 22 Jan 2025 15:35:45 +0000
Message-ID: <375863.patch.3945fc6146bf@nixpkgs.nixlore.dev>
In-Reply-To: <375863@nixpkgs.nixlore.dev>
References: <375863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375863/commits/3945fc6146bf4afa6196276df636d56e0bdc786d
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/scala-cli/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
index 9a7c1b45cf9e..e355ae64bf68 100644
--- a/pkgs/development/tools/build-managers/scala-cli/default.nix
+++ b/pkgs/development/tools/build-managers/scala-cli/default.nix
@@ -86,7 +86,10 @@ stdenv.mkDerivation {
     license = licenses.asl20;
     description = "Command-line tool to interact with the Scala language";
     mainProgram = "scala-cli";
-    maintainers = [ maintainers.kubukoz ];
+    maintainers = with maintainers; [
+      kubukoz
+      agilesteel
+    ];
     inherit platforms;
   };
 
