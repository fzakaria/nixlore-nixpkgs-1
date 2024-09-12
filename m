From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Thu, 12 Sep 2024 09:44:05 +0000
Message-ID: <341355.patch.261cad4b06e1@nixpkgs.nixlore.dev>
In-Reply-To: <341355@nixpkgs.nixlore.dev>
References: <341355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341355/commits/261cad4b06e195280b971db47d27222f027698a1
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htb-toolkit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
index 1f94e2030fe0..0296590ac33f 100644
--- a/pkgs/by-name/ht/htb-toolkit/package.nix
+++ b/pkgs/by-name/ht/htb-toolkit/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage {
     owner = "D3vil0p3r";
     repo = "htb-toolkit";
     # https://github.com/D3vil0p3r/htb-toolkit/issues/3
-    rev = "b005cd275a0b00d3fb1acc22aebe1c412b11fa71";
+    rev = "25a4c0baffd10bcf16ac4d144b665c03742e5cf5";
     hash = "sha256-o91p/m06pm9qoYZZVh+qHulqHO2G7xVJQPpEvRsq+8Q=";
   };
 
