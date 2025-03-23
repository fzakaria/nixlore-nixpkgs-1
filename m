From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cosmic-session: add maintainer: thefossguy
Date: Sun, 23 Mar 2025 07:05:56 +0000
Message-ID: <392291.patch.e4893d91e55f@nixpkgs.nixlore.dev>
In-Reply-To: <392291@nixpkgs.nixlore.dev>
References: <392291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392291/commits/e4893d91e55f9f16113b236433b9b8381c5cfa35
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index ddf898ce84f3..36971652d72a 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       a-kenji
       nyabinary
+      thefossguy
     ];
     platforms = platforms.linux;
   };
