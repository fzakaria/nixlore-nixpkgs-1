From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dra-cla: 0-unstable-2024-06-07 -> 3.0.5
Date: Thu, 05 Dec 2024 17:03:44 +0000
Message-ID: <362130.patch.ddf76258622b@nixpkgs.nixlore.dev>
In-Reply-To: <362130@nixpkgs.nixlore.dev>
References: <362130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362130/commits/ddf76258622ba9e4a1209b099702f9bf7ef7f40a
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dra-cla/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dra-cla/package.nix b/pkgs/by-name/dr/dra-cla/package.nix
index 452980565a08..13b35e629c0e 100644
--- a/pkgs/by-name/dr/dra-cla/package.nix
+++ b/pkgs/by-name/dr/dra-cla/package.nix
@@ -15,13 +15,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "dra-cla";
-  version = "0-unstable-2024-06-07";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "CoolnsX";
     repo = "dra-cla";
-    rev = "24d7eaa5d433bc2cbbba4f23552cd812506fefee";
-    hash = "sha256-BmBQSkLSq+BaxkzXEy3hlI3qNq2NCIoGKDKt7gyDz+s=";
+    # upstream is not tagging releases
+    rev = "68e9868354bd9fefa72dbe1e7991bc1f6d184aa2";
+    hash = "sha256-CF9XSbkhTrfNE6iR6Q/VWA8x0eDxRKy0Bz0YUuOEEt4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
