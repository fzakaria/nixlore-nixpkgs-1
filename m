From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] adwaita-icon-theme-legacy: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:30 +0000
Message-ID: <346488.patch.7958023b3f98@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/7958023b3f98de048dc398e494c9ac825f27bd39
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
index 3ffe3c70f17c..62686f251f16 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Fullcolor icon theme providing fallback for legacy apps";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy";
+    changelog = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = licenses.cc-by-sa-30;
     maintainers = teams.gnome.members;
     platforms = platforms.all;
