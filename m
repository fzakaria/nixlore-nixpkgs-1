From: "Franco Cortesi" <cortesifranco3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] inv-sig-helper: 0-unstable-2025-02-26 -> 0-unstable-2025-03-24
Date: Tue, 01 Apr 2025 14:59:54 +0000
Message-ID: <395203.patch.ce8afc3de6a4@nixpkgs.nixlore.dev>
In-Reply-To: <395203@nixpkgs.nixlore.dev>
References: <395203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395203/commits/ce8afc3de6a4bd4a0f6944ac11c68bc488804e63
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f16337f7b34666caac5d9aa65589485a63fe3ae9)
---
 pkgs/by-name/in/inv-sig-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 55d78bafc9c9..f949fb24f871 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "inv-sig-helper";
-  version = "0-unstable-2025-02-26";
+  version = "0-unstable-2025-03-25";
 
   src = fetchFromGitHub {
     owner = "iv-org";
     repo = "inv_sig_helper";
-    rev = "add99d6a654bae838b030914a7fef8252406fc45";
-    hash = "sha256-p1cbXYmKBoeXF4L9XKc5jc79KW8dxzDbjZiUSMJQDs8=";
+    rev = "318e555b2b08921ec9262ef5b269548f0e806834";
+    hash = "sha256-NgowxT2EuOQxUvW5niM7rtNkdSkadlsiiOiqb9JDjdE=";
   };
 
   useFetchCargoVendor = true;
