From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsdkv5: add mainProgram
Date: Wed, 01 May 2024 07:06:34 +0000
Message-ID: <308191.patch.f2a0a5d41e8f@nixpkgs.nixlore.dev>
In-Reply-To: <308191@nixpkgs.nixlore.dev>
References: <308191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308191/commits/f2a0a5d41e8fb9f6ebd58ab4d3ac070cf9a73bb2
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsdkv5/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsdkv5/package.nix b/pkgs/by-name/rs/rsdkv5/package.nix
index 7de35e1f7889..73c771c18211 100644
--- a/pkgs/by-name/rs/rsdkv5/package.nix
+++ b/pkgs/by-name/rs/rsdkv5/package.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfreeRedistributable;
     maintainers = [ lib.maintainers.puffnfresh ];
     platforms = lib.platforms.linux;
+    mainProgram = "RSDKv5U";
   };
 }
