From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stirling-pdf: Disable proprietary features
Date: Tue, 08 Jul 2025 20:38:24 +0000
Message-ID: <423606.patch.148e2e3d4924@nixpkgs.nixlore.dev>
In-Reply-To: <423606@nixpkgs.nixlore.dev>
References: <423606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423606/commits/148e2e3d49249a0f2109fac40f501cbd403cd67e
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 51f64c4e4aee..1ed29fca0573 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   gradleFlags = [
     "-x"
     "spotlessApply"
+    "-DDISABLE_ADDITIONAL_FEATURES=true"
   ];
 
   doCheck = true;
