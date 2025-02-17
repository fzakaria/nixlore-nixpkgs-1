From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] tart: avoid using finalAttrs.pname
Date: Mon, 17 Feb 2025 14:43:59 +0000
Message-ID: <382840.patch.bab5d497b63b@nixpkgs.nixlore.dev>
In-Reply-To: <382840@nixpkgs.nixlore.dev>
References: <382840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382840/commits/bab5d497b63b0a47d728ba526ba490ec2f62ca41
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tart/package.nix b/pkgs/by-name/ta/tart/package.nix
index 2d0fc60ad3ab..7f1b68712fbc 100644
--- a/pkgs/by-name/ta/tart/package.nix
+++ b/pkgs/by-name/ta/tart/package.nix
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       emilytrau
       aduh95
     ];
-    mainProgram = finalAttrs.pname;
+    mainProgram = "tart";
     platforms = [
       "aarch64-darwin"
       "x86_64-darwin"
