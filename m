From: "Philipp Conrad" <philipp8101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat-extras: 2024.07.10 -> 2024.08.24
Date: Tue, 01 Apr 2025 22:36:24 +0000
Message-ID: <395320.patch.7529d77091a5@nixpkgs.nixlore.dev>
In-Reply-To: <395320@nixpkgs.nixlore.dev>
References: <395320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395320/commits/7529d77091a5ff9416c31ae580be4dfdddc72868
X-GitHub-Login: philipp8101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
index 323b1dc21cc7..184b1bd39113 100644
--- a/pkgs/tools/misc/bat-extras/default.nix
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -39,13 +39,13 @@ let
   # This includes the complete source so the per-script derivations can run the tests.
   core = stdenv.mkDerivation rec {
     pname = "bat-extras";
-    version = "2024.07.10";
+    version = "2024.08.24";
 
     src = fetchFromGitHub {
       owner = "eth-p";
       repo = "bat-extras";
       rev = "v${version}";
-      hash = "sha256-6IRAKSy5f/WcQZBcJKVSweTjHLznzdxhsyx074bXnUQ=";
+      hash = "sha256-xkND/w6UNC58dC8WrsifwjqU9ZI4yUUq+ZljkhhUNT8=";
       fetchSubmodules = true;
     };
 
