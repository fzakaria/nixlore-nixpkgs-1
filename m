From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] gnome-flashback: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:36 +0000
Message-ID: <346488.patch.6757e4004c16@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/6757e4004c16c63e562ee20c428409c6fde7377a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-flashback/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-flashback/package.nix b/pkgs/by-name/gn/gnome-flashback/package.nix
index d8dae346f057..cd7f73765189 100644
--- a/pkgs/by-name/gn/gnome-flashback/package.nix
+++ b/pkgs/by-name/gn/gnome-flashback/package.nix
@@ -215,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GNOME 2.x-like session for GNOME 3";
     mainProgram = "gnome-flashback";
     homepage = "https://gitlab.gnome.org/GNOME/gnome-flashback";
+    changelog = "https://gitlab.gnome.org/GNOME/gnome-flashback/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = licenses.gpl2;
     maintainers = teams.gnome.members;
     platforms = platforms.linux;
