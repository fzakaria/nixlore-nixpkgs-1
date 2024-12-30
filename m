From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pam_ldap: 186 -> 0-unstable-2024-02-22
Date: Mon, 30 Dec 2024 01:31:44 +0000
Message-ID: <369276.patch.e26e47eb81aa@nixpkgs.nixlore.dev>
In-Reply-To: <369276@nixpkgs.nixlore.dev>
References: <369276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369276/commits/e26e47eb81aa6b4495936cbb1b63c728be4df9f7
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pa/pam_ldap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pam_ldap/package.nix b/pkgs/by-name/pa/pam_ldap/package.nix
index 78238155c7ae..6bd6d4b72822 100644
--- a/pkgs/by-name/pa/pam_ldap/package.nix
+++ b/pkgs/by-name/pa/pam_ldap/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pam_ldap";
-  version = "186";
+  version = "0-unstable-2024-02-22";
 
   src = fetchFromGitHub {
     owner = "PADL";
     repo = "pam_ldap";
-    rev = "d1c2e08e4b023708648e2d720add19da6caf77d0";
-    hash = "sha256-W0n01HqWZaEoVShXJyND3xGe+snClGm+GZRw7P4fX10=";
+    rev = "656448f091cbeb9efb3ece08e6868e40b8e7b6f8";
+    hash = "sha256-o2RBewxhaXcMW9KIRwlxFv6YaWxaBngafvjEYxFchX4=";
   };
 
   postPatch = ''
