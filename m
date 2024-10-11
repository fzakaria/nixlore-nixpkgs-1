From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit: 3.9.6 -> 3.9.7
Date: Fri, 11 Oct 2024 21:07:39 +0000
Message-ID: <347994.patch.9c5de48df051@nixpkgs.nixlore.dev>
In-Reply-To: <347994@nixpkgs.nixlore.dev>
References: <347994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347994/commits/9c5de48df051c39310d69ee4ad77313fb620f946
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gerritcodereview.com/3.9.html#397

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/applications/version-management/gerrit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gerrit/default.nix b/pkgs/applications/version-management/gerrit/default.nix
index 696120126821..a56026f81937 100644
--- a/pkgs/applications/version-management/gerrit/default.nix
+++ b/pkgs/applications/version-management/gerrit/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gerrit";
-  version = "3.9.6";
+  version = "3.9.7";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${version}.war";
-    hash = "sha256-O3QYzBsRsdIv8lDUq/yQ0ZVLlJcIUZKfr2MrvRmeF5s=";
+    hash = "sha256-vnKMXcpXg8Fwo1hoKAvlZuD9aZzQksihTAbziKRj324=";
   };
 
   buildCommand = ''
