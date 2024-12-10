From: "Riccardo Casatta" <riccardo@casatta.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elements: 23.2.1 -> 23.2.4
Date: Tue, 10 Dec 2024 14:11:58 +0000
Message-ID: <363933.patch.115f8bf36d64@nixpkgs.nixlore.dev>
In-Reply-To: <363933@nixpkgs.nixlore.dev>
References: <363933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363933/commits/115f8bf36d640476d528204668882302d9085a7c
X-GitHub-Login: RCasatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/elements/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/elements/default.nix b/pkgs/applications/blockchains/elements/default.nix
index 01abe7c2974e..74adc8febc55 100644
--- a/pkgs/applications/blockchains/elements/default.nix
+++ b/pkgs/applications/blockchains/elements/default.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation rec {
   pname = if withGui then "elements" else "elementsd";
-  version = "23.2.1";
+  version = "23.2.4";
 
   src = fetchFromGitHub {
     owner = "ElementsProject";
     repo = "elements";
     rev = "elements-${version}";
-    sha256 = "sha256-qHtSgfZGZ4Beu5fsJAOZm8ejj7wfHBbOS6WAjOrCuw4=";
+    sha256 = "sha256-UNjYkEZBjGuhkwBxSkNXjBBcLQqoan/afCLhoR2lOY4=";
   };
 
   patches = [
