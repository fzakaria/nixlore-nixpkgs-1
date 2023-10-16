From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libicns: unstable-2022-04-10 -> 0.8.1-unstable-2022-04-10
Date: Mon, 16 Oct 2023 14:09:54 +0000
Message-ID: <261420.patch.ed8270ec36b4@nixpkgs.nixlore.dev>
In-Reply-To: <261420@nixpkgs.nixlore.dev>
References: <261420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261420/commits/ed8270ec36b4d9251a314fa6a70cf9743047bab2
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conform to version format for non-released revision.

Co-authored-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/libraries/libicns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libicns/default.nix b/pkgs/development/libraries/libicns/default.nix
index 45fad4459a8c..fc2fa9b66487 100644
--- a/pkgs/development/libraries/libicns/default.nix
+++ b/pkgs/development/libraries/libicns/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "libicns";
-  version = "unstable-2022-04-10";
+  version = "0.8.1-unstable-2022-04-10";
 
   src = fetchgit {
     name = "libicns";
