From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime4-dev: 4188 -> 4191
Date: Sat, 01 Feb 2025 21:18:32 +0000
Message-ID: <378651.patch.513a2746b238@nixpkgs.nixlore.dev>
In-Reply-To: <378651@nixpkgs.nixlore.dev>
References: <378651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378651/commits/513a2746b238ba7ad9d8d04bdd69610f0b9c6fd3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index d95390075aa0..b4f8852f31e5 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -11,9 +11,9 @@ in
   } { };
 
   sublime4-dev = common {
-    buildVersion = "4188";
+    buildVersion = "4191";
     dev = true;
-    x64sha256 = "b7JyJ9cPxb/Yjy9fvcz/m6OLETxMd8rwkmrEyMGAjjc=";
-    aarch64sha256 = "oGL0UtQge21oH6p6BNsRkxqgvdi9PkT/uwZTYygu+ng=";
+    x64sha256 = "fJy0BNToM8beMv5jYdFiecyjudzTG+r0mEpi9erZs4A=";
+    aarch64sha256 = "KgqZ9+rEGM9wcgqk+CenFInmDc3jPMdnRBpTREHBpjE=";
   } { };
 }
