From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brillo: update license
Date: Sun, 23 Mar 2025 00:45:25 +0000
Message-ID: <392236.patch.03051141143c@nixpkgs.nixlore.dev>
In-Reply-To: <392236@nixpkgs.nixlore.dev>
References: <392236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392236/commits/03051141143c48c5d1a7b43feff70b0410a1e712
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brillo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brillo/package.nix b/pkgs/by-name/br/brillo/package.nix
index 07e8ff4a47c5..ed67064892d4 100644
--- a/pkgs/by-name/br/brillo/package.nix
+++ b/pkgs/by-name/br/brillo/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/cameronnemo/brillo";
     mainProgram = "brillo";
     license = [
-      licenses.gpl3
+      licenses.gpl3Only
       licenses.bsd0
     ];
     platforms = platforms.linux;
