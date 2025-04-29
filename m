From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fleet: add myself to the maintainers
Date: Tue, 29 Apr 2025 18:21:10 +0000
Message-ID: <402876.patch.a09c800fc31f@nixpkgs.nixlore.dev>
In-Reply-To: <402876@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876/commits/a09c800fc31f8dc89734bb197bd67e81f13ae60b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 0b2c945d6801..5aee04b633e4 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -46,6 +46,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       asauzeau
+      lesuisse
     ];
     mainProgram = "fleet";
   };
