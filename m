From: "TheDuckWithAMonocle" <theduckwithamonocle@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apple-fonts; init at 1.0.3
Date: Sun, 07 Jan 2024 14:46:10 +0000
Message-ID: <279387.patch.9e89bca9ffd1@nixpkgs.nixlore.dev>
In-Reply-To: <279387@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387/commits/9e89bca9ffd1e9d76e8e323187d627ad31729b33
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apple-fonts/package.nix b/pkgs/by-name/ap/apple-fonts/package.nix
index 1576bdf58235..8a26ccb2a06a 100644
--- a/pkgs/by-name/ap/apple-fonts/package.nix
+++ b/pkgs/by-name/ap/apple-fonts/package.nix
@@ -2,7 +2,7 @@
 
 let
   pro = fetchurl {
-    url = "";
+    url = "https://archive.org/download/sf-pro_202401/SF-Pro.dmg";
     hash = "sha256-nkuHge3/Vy8lwYx9z+pvsQZfzrNIP4K0OutpPl4yXn0=";
   };
 
