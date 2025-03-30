From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoarder: set mainProgram
Date: Sun, 30 Mar 2025 15:03:26 +0000
Message-ID: <394634.patch.00886fb78279@nixpkgs.nixlore.dev>
In-Reply-To: <394634@nixpkgs.nixlore.dev>
References: <394634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394634/commits/00886fb782795e968228cd594a59fdaf193e3a20
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hoarder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
index 25073f3d6fd4..f995ce22112a 100644
--- a/pkgs/by-name/ho/hoarder/package.nix
+++ b/pkgs/by-name/ho/hoarder/package.nix
@@ -138,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.three ];
+    mainProgram = "hoarder-cli";
     platforms = lib.platforms.linux;
   };
 })
