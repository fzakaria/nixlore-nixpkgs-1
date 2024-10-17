From: "pcasaretto" <paulo.casaretto@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lnav: add pcasaretto as mantainer
Date: Thu, 17 Oct 2024 13:40:55 +0000
Message-ID: <349284.patch.ea21ccf67c95@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284/commits/ea21ccf67c95ce01d9cb159d28d65d91077bd65b
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnav/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 02a118320353..2d2378e9df5b 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       dochang
       symphorien
+      pcasaretto
     ];
     platforms = platforms.unix;
     mainProgram = "lnav";
