From: "Mia" <59005594+kawaiiepic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update wvkbd to 0.16
Date: Wed, 29 Jan 2025 19:06:29 +0000
Message-ID: <377795.patch.407383baac30@nixpkgs.nixlore.dev>
In-Reply-To: <377795@nixpkgs.nixlore.dev>
References: <377795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377795/commits/407383baac305fc05e843cc71d28dbf2d14860a8
X-GitHub-Login: kawaiiepic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wvkbd/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index 0901ee9bf69e..6e3c586a5e30 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -10,17 +10,18 @@
   cairo,
   pkg-config,
   libxkbcommon,
+  scdoc,
 }:
 
 stdenv.mkDerivation rec {
   pname = "wvkbd";
-  version = "0.15";
+  version = "0.16";
 
   src = fetchFromGitHub {
     owner = "jjsullivan5196";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-9gDxMH1hghqjcXlbda7CHjDdjcjApjjie7caihKIg9M=";
+    sha256 = "sha256-8KRJsx0Zv1VH/lR/QEE9kkzEY2qWihHaog2YxgNd4Rs=";
   };
 
   postPatch = ''
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     pango
     wayland
+    scdoc
   ];
   installFlags = [ "PREFIX=$(out)" ];
 
