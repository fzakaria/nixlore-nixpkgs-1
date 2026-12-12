From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secrethound: 1.3.3 -> 1.3.4
Date: Sat, 12 Dec 2026 05:46:17 +0000
Message-ID: <601173.patch.775025418803@nixpkgs.nixlore.dev>
In-Reply-To: <601173@nixpkgs.nixlore.dev>
References: <601173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601173/commits/775025418803584c22d32d90879739df1f50eca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secrethound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secrethound/package.nix b/pkgs/by-name/se/secrethound/package.nix
index 4a7dde7a22c3..edbf1299c216 100644
--- a/pkgs/by-name/se/secrethound/package.nix
+++ b/pkgs/by-name/se/secrethound/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "secrethound";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "rafabd1";
     repo = "SecretHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/P1EgmFch8AMCXuLshZ8HON4q0aaKxKaJRscvRLUm/w=";
+    hash = "sha256-nyRMvoQsg6cpJMQGWxaZvAKQes5hFaYX2HwoNYPZNyw=";
   };
 
   vendorHash = "sha256-Gpbz7Cc6CyQDd3BaNfVIVKL36W/u+sM5g7dJ0Ey+6y8=";
