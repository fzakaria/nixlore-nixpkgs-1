From: "Alexander Linder" <seine@eloque.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] televido: add missing gstreamer plugins for livestreams
Date: Thu, 17 Apr 2025 20:26:37 +0000
Message-ID: <399571.patch.e7db5c4d2c5a@nixpkgs.nixlore.dev>
In-Reply-To: <399571@nixpkgs.nixlore.dev>
References: <399571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399571/commits/e7db5c4d2c5aaca588cd3870873881670f6a679f
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/televido/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
index 1a3e5ce4658c..1da3458e257a 100644
--- a/pkgs/by-name/te/televido/package.nix
+++ b/pkgs/by-name/te/televido/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-libav
+    gst_all_1.gst-plugins-bad
   ];
 
   meta = {
