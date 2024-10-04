From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] eog: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:32 +0000
Message-ID: <346488.patch.0ab0da168231@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/0ab0da16823103e10f6b4d6ed32b250191896399
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eo/eog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/eo/eog/package.nix b/pkgs/by-name/eo/eog/package.nix
index 4cd9ee24860a..43973562e986 100644
--- a/pkgs/by-name/eo/eog/package.nix
+++ b/pkgs/by-name/eo/eog/package.nix
@@ -118,6 +118,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "GNOME image viewer";
     homepage = "https://gitlab.gnome.org/GNOME/eog";
+    changelog = "https://gitlab.gnome.org/GNOME/eog/-/blob/${version}/NEWS?ref_type=tags";
     license = licenses.gpl2Plus;
     maintainers = teams.gnome.members;
     platforms = platforms.unix;
