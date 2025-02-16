From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/su/surrealdb/package.nix
Date: Sun, 16 Feb 2025 08:39:19 +0000
Message-ID: <382512.patch.040ad6961fd3@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512/commits/040ad6961fd3c4316ed1750bf4d1d1f4f000991b
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: raf <raf@notashelf.dev>
---
 pkgs/by-name/su/surrealdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 8f7022301761..2711eb83c15c 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -17,7 +17,7 @@
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealdb";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-gsIeoxSfbHHSdpPn6xAB/t5w3cLtpu6MjTuf5xsI6wI=";
   };
 
