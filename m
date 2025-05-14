From: "Kevin van Zonneveld" <kevin@vanzonneveld.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] Add @kvz and @Acconut as maintainers of tusd (#406699)
Date: Wed, 14 May 2025 10:23:19 +0000
Message-ID: <406990.patch.0e6cbafb1756@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/0e6cbafb1756fe68bed62faac49ee4e9feb6941f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 12 ++++++++++++
 pkgs/by-name/tu/tusd/package.nix |  2 ++
 2 files changed, 14 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ee49d7a7d0ef..7eb2a705ffc9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -537,6 +537,12 @@
       }
     ];
   };
+  Acconut = {
+    email = "marius@transloadit.com";
+    github = "Acconut";
+    githubId = 1375043;
+    name = "Marius Kleidl";
+  };
   acesyde = {
     name = "Pierre-Emmanuel Mercier";
     email = "acesyde@gmail.com";
@@ -13423,6 +13429,12 @@
     githubId = 58425080;
     name = "Viktor Pocedulić";
   };
+  kvz = {
+    email = "kevin@transloadit.com";
+    github = "kvz";
+    githubId = 26752;
+    name = "Kevin van Zonneveld";
+  };
   kwaa = {
     name = "藍+85CD";
     email = "kwa@kwaa.dev";
diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index 387352e4f553..5cc36513d403 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -33,6 +33,8 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       nh2
       kalbasit
+      kvz
+      Acconut
     ];
   };
 }
