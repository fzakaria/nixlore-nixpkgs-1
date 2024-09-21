From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add fnune
Date: Sat, 21 Sep 2024 09:02:53 +0000
Message-ID: <343462.patch.a4a742b6b6b6@nixpkgs.nixlore.dev>
In-Reply-To: <343462@nixpkgs.nixlore.dev>
References: <343462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343462/commits/a4a742b6b6b65c570be2f723cbad0d467f5acc69
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 7 +++++++
 pkgs/kde/third-party/koi/default.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e02c9c8cec3..4ed9383d5e04 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7053,6 +7053,13 @@
     githubId = 5918766;
     name = "Franz Thoma";
   };
+  fnune = {
+    email = "fausto.nunez@mailbox.org";
+    github = "fnune";
+    githubId = 16181067;
+    name = "Fausto Núñez Alberro";
+    keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
+  };
   foo-dogsquared = {
     email = "foodogsquared@foodogsquared.one";
     github = "foo-dogsquared";
diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
index dab4e10564d4..1c1d3c92172b 100644
--- a/pkgs/kde/third-party/koi/default.nix
+++ b/pkgs/kde/third-party/koi/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl3;
     platforms = platforms.linux;
     homepage = "https://github.com/baduhai/Koi";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fnune ];
   };
 }
