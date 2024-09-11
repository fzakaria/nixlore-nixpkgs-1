From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Apply suggestions from code review
Date: Wed, 11 Sep 2024 19:55:56 +0000
Message-ID: <341239.patch.50924ca2b97e@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/50924ca2b97e37e64d14f1ec35c39ab84d89d346
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ta/tacent/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index 6218bdcd5069..8c71431bf4a3 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -34,5 +34,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ PopeRigby ];
     platforms = lib.platforms.linux;
   };
-
 }
