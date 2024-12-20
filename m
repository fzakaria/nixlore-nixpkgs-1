From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] forgejo-lts: Fix invalid string escape
Date: Fri, 20 Dec 2024 19:55:44 +0000
Message-ID: <366919.patch.8f43aca1dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <366919@nixpkgs.nixlore.dev>
References: <366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366919/commits/8f43aca1dbf2b7d0e8331b0021b2dc2349b605c2
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/lts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 19c62f388986..3b7a8f5e7095 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -6,7 +6,7 @@ import ./generic.nix {
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"
-    "v(7\.[0-9.]+)"
+    "v(7\\.[0-9.]+)"
     "--override-filename"
     "pkgs/by-name/fo/forgejo/lts.nix"
   ];
