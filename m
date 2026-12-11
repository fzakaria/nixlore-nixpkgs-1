From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] footswitch: fix __structuredAttrs attribute
Date: Fri, 11 Dec 2026 23:12:08 +0000
Message-ID: <601081.patch.a9ad9ff9821e@nixpkgs.nixlore.dev>
In-Reply-To: <601081@nixpkgs.nixlore.dev>
References: <601081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601081/commits/a9ad9ff9821ee21e7e359a94981ef0772a76f80a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/footswitch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/footswitch/package.nix b/pkgs/by-name/fo/footswitch/package.nix
index 692f7a779a4c..d97b74ccb1fd 100644
--- a/pkgs/by-name/fo/footswitch/package.nix
+++ b/pkgs/by-name/fo/footswitch/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   pname = "footswitch";
   version = "1.0-unstable-2023-10-10";
 
-  __finalAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
