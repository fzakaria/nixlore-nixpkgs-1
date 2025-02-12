From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gmic: remove maintainer entry
Date: Wed, 12 Feb 2025 11:15:58 +0000
Message-ID: <381431.patch.207ba1605d24@nixpkgs.nixlore.dev>
In-Reply-To: <381431@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431/commits/207ba1605d24e3f049623ffeb711bb84db511e9c
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 44b39a4da514..49b438734a72 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -144,6 +144,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open and full-featured framework for image processing";
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
-    maintainers = [ lib.maintainers.timoteuszelle ];
   };
 })
