From: "KFearsoff" <66781795+KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove kfears from maintainers
Date: Sun, 15 Sep 2024 19:08:54 +0000
Message-ID: <342128.patch.5e5353049e7e@nixpkgs.nixlore.dev>
In-Reply-To: <342128@nixpkgs.nixlore.dev>
References: <342128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342128/commits/5e5353049e7e29fd33884e906b90ddf60ec8610e
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 7 -------
 nixos/tests/grafana/provision/default.nix  | 2 +-
 pkgs/tools/networking/openvpn3/default.nix | 2 +-
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78100e49ad34..eabddaab16c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10889,13 +10889,6 @@
     githubId = 8211181;
     name = "Kevin Kandlbinder";
   };
-  kfears = {
-    email = "kfearsoff@gmail.com";
-    github = "KFearsoff";
-    githubId = 66781795;
-    matrix = "@kfears:matrix.org";
-    name = "KFears";
-  };
   kfollesdal = {
     email = "kfollesdal@gmail.com";
     github = "kfollesdal";
diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
index 775fae9b71ba..4a137638800b 100644
--- a/nixos/tests/grafana/provision/default.nix
+++ b/nixos/tests/grafana/provision/default.nix
@@ -162,7 +162,7 @@ in {
   name = "grafana-provision";
 
   meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
+    maintainers = [ willibutz ];
   };
 
   inherit nodes;
diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
index 5ab94c798f4f..9473277d291f 100644
--- a/pkgs/tools/networking/openvpn3/default.nix
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
     description = "OpenVPN 3 Linux client";
     license = licenses.agpl3Plus;
     homepage = "https://github.com/OpenVPN/openvpn3-linux/";
-    maintainers = with maintainers; [ shamilton kfears ];
+    maintainers = with maintainers; [ shamilton ];
     platforms = platforms.linux;
   };
 }
