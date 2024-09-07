From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decibels: add gst-libav to support more format
Date: Sat, 07 Sep 2024 03:06:29 +0000
Message-ID: <340241.patch.84c1b25a7821@nixpkgs.nixlore.dev>
In-Reply-To: <340241@nixpkgs.nixlore.dev>
References: <340241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340241/commits/84c1b25a7821a51bf1ab007da66629406335c381
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decibels/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
index 2921c1897356..ebacf8ea3ffc 100644
--- a/pkgs/by-name/de/decibels/package.nix
+++ b/pkgs/by-name/de/decibels/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-base # for GstVideo
     gst_all_1.gst-plugins-bad # for GstPlay
     gst_all_1.gst-plugins-good # for scaletempo
+    gst_all_1.gst-libav
     libadwaita
   ];
 
