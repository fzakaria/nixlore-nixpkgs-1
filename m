From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morgen: electron_28 -> electron_29
Date: Wed, 12 Jun 2024 11:25:59 +0000
Message-ID: <319301.patch.286beb5f80e1@nixpkgs.nixlore.dev>
In-Reply-To: <319301@nixpkgs.nixlore.dev>
References: <319301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319301/commits/286beb5f80e10bfc4e2acf81c1a5596236b0b635
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0def6bf6c19..26f2eb745b4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10643,7 +10643,7 @@ with pkgs;
   mole = callPackage ../tools/networking/mole { };
 
   morgen = callPackage ../applications/office/morgen {
-    electron = electron_28;
+    electron = electron_29;
   };
 
   mosh = callPackage ../tools/networking/mosh { };
