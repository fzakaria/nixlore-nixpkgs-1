From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-conduit: add SchweGELBin as maintainer
Date: Mon, 07 Jul 2025 14:15:28 +0000
Message-ID: <423219.patch.991c1aae58af@nixpkgs.nixlore.dev>
In-Reply-To: <423219@nixpkgs.nixlore.dev>
References: <423219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423219/commits/991c1aae58af165ddfb4f9a5ca3b5ee4d91f2a77
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-conduit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index ce6313251628..0b56b21a3a5b 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -59,6 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       pstn
+      SchweGELBin
     ];
     mainProgram = "conduit";
   };
