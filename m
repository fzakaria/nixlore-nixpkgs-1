From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_20/20]_gtk-frdp:_0-unstable-2024-07-03_=E2=86=92_0-unsta?= =?utf-8?q?ble-2024-12-23?=
Date: Sat, 08 Feb 2025 22:00:32 +0000
Message-ID: <380474.patch.7de60b8d1502@nixpkgs.nixlore.dev>
In-Reply-To: <380474@nixpkgs.nixlore.dev>
References: <380474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380474/commits/7de60b8d1502ab4f137748bc7961e77953c6ee56
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk-frdp/-/compare/6cfdc840159bb349310c3b81cd2df949f1522760...46ca0beb9b5bf8c9b245a596231016bcca9baf6b
---
 pkgs/by-name/gt/gtk-frdp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-frdp/package.nix b/pkgs/by-name/gt/gtk-frdp/package.nix
index b2956f1926aa..8c777b771985 100644
--- a/pkgs/by-name/gt/gtk-frdp/package.nix
+++ b/pkgs/by-name/gt/gtk-frdp/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk-frdp";
-  version = "0-unstable-2024-07-03";
+  version = "0-unstable-2024-12-23";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = pname;
-    rev = "6cfdc840159bb349310c3b81cd2df949f1522760";
-    sha256 = "Fth2kaZEy5pOvaHu10Mr/6awWuAeyQ1T9JbNL9Sl8fU=";
+    rev = "46ca0beb9b5bf8c9b245a596231016bcca9baf6b";
+    sha256 = "zRC3YVe2WwOmVzEDaJwsct3YQ4ZbvYTr2CTyRmfCXFY=";
   };
 
   nativeBuildInputs = [
