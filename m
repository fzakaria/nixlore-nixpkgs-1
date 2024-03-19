From: "quantenzitrone" <74491719+quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fido2luks: remove prusnak as maintainer
Date: Tue, 19 Mar 2024 17:53:03 +0000
Message-ID: <297238.patch.7f308fc2f7e9@nixpkgs.nixlore.dev>
In-Reply-To: <297238@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238/commits/7f308fc2f7e910e624cb1628cd7de5013d5ce1c8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/by-name/fi/fido2luks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fido2luks/package.nix b/pkgs/by-name/fi/fido2luks/package.nix
index 123b73819bdc..c3ce48cd17f4 100644
--- a/pkgs/by-name/fi/fido2luks/package.nix
+++ b/pkgs/by-name/fi/fido2luks/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     description = "Decrypt your LUKS partition using a FIDO2 compatible authenticator";
     homepage = "https://github.com/shimunn/fido2luks";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ prusnak mmahut ];
+    maintainers = with maintainers; [ mmahut ];
     platforms = platforms.linux;
   };
 }
