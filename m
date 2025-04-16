From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/geocode-glib: point to geocode-glib_2
Date: Wed, 16 Apr 2025 07:18:41 +0000
Message-ID: <399091.patch.25aeff88f509@nixpkgs.nixlore.dev>
In-Reply-To: <399091@nixpkgs.nixlore.dev>
References: <399091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399091/commits/25aeff88f509cc87ef8ac0a6d4ba562e2be9fb00
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/geocode-glib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installed-tests/geocode-glib.nix b/nixos/tests/installed-tests/geocode-glib.nix
index 76a32ee2849a..3fc5dc313a24 100644
--- a/nixos/tests/installed-tests/geocode-glib.nix
+++ b/nixos/tests/installed-tests/geocode-glib.nix
@@ -11,5 +11,5 @@ makeInstalledTest {
     ];
   };
 
-  tested = pkgs.geocode-glib;
+  tested = pkgs.geocode-glib_2;
 }
