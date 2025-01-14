From: "Ota Mares" <1375307+omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add omares
Date: Tue, 14 Jan 2025 23:24:45 +0000
Message-ID: <373883.patch.5e51b6f00c26@nixpkgs.nixlore.dev>
In-Reply-To: <373883@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883/commits/5e51b6f00c26951d106e5ed665990d0170d5592f
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 7 +++++++
 pkgs/by-name/sc/scrypted/package.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3d03f99db7f..8dfbfe3c4f84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17224,6 +17224,13 @@
     githubId = 4728903;
     name = "Owen Lynch";
   };
+  omares = {
+    email = "nixpkgs@mres.me";
+    github = "omares";
+    githubId = 1375307;
+    name = "Ota Mares";
+    keys = [ { fingerprint = "gFRzYaOzwdT2ipiB7GoOotds1SPhu7YcfB1ozj6Z/Ng"; } ];
+  };
   omasanori = {
     github = "omasanori";
     githubId = 167209;
diff --git a/pkgs/by-name/sc/scrypted/package.nix b/pkgs/by-name/sc/scrypted/package.nix
index 6d6c296b2d19..ac50112cdfbd 100644
--- a/pkgs/by-name/sc/scrypted/package.nix
+++ b/pkgs/by-name/sc/scrypted/package.nix
@@ -48,6 +48,6 @@ in
     homepage = "https://github.com/koush/scrypted";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    # maintainers = lib.maintainers [ ];
+    maintainers = with lib.maintainers; [ omares ];
   };
 }
