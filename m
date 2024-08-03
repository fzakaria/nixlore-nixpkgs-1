From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdav: 4.2.0 -> 5.1.0
Date: Sat, 03 Aug 2024 17:11:09 +0000
Message-ID: <332028.patch.bd9880a4d575@nixpkgs.nixlore.dev>
In-Reply-To: <332028@nixpkgs.nixlore.dev>
References: <332028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332028/commits/bd9880a4d5755217c19278968b83212a191932a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/webdav/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/webdav/default.nix b/pkgs/servers/webdav/default.nix
index bcc80dd5ba53..9349b9abfe7b 100644
--- a/pkgs/servers/webdav/default.nix
+++ b/pkgs/servers/webdav/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "webdav";
-  version = "4.2.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     rev = "v${version}";
-    sha256 = "sha256-4rgDO1vItmmCRXRiO24MPa9IPzrsfzCWLH6hl6oKkxk=";
+    sha256 = "sha256-6hDMu3IgyQeRSxo1z3TAjrEH/XwdfHvoLVjyVwa0LdU=";
   };
 
-  vendorHash = "sha256-az+EasmKitFPWD5JfKaSKZGok/n/dPmIv90RiL750KY=";
+  vendorHash = "sha256-LQePicQUm55c0lzVCF6au2v3BfXvGIJHNn2SpTQEjpU=";
 
   meta = with lib; {
     description = "Simple WebDAV server";
