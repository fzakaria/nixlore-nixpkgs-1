From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] anubis: add defelo as maintainer
Date: Wed, 11 Jun 2025 19:45:33 +0000
Message-ID: <415932.patch.588af0fe4d01@nixpkgs.nixlore.dev>
In-Reply-To: <415932@nixpkgs.nixlore.dev>
References: <415932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415932/commits/588af0fe4d01cc3fabd27e1df47e252e2fdf38db
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index c5976c41a4ab..50ca02b7ad17 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -83,6 +83,7 @@ buildGoModule (finalAttrs: {
       soopyc
       ryand56
       sigmasquadron
+      defelo
     ];
     mainProgram = "anubis";
   };
