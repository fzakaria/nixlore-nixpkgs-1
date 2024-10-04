From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] gnome-klotski: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:23 +0000
Message-ID: <346488.patch.5f8b28aa851a@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/5f8b28aa851a8134eb37a5134cbee0d8937d4796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-klotski/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-klotski/package.nix b/pkgs/by-name/gn/gnome-klotski/package.nix
index 6e47d856c64f..eed4c62178bd 100644
--- a/pkgs/by-name/gn/gnome-klotski/package.nix
+++ b/pkgs/by-name/gn/gnome-klotski/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/GNOME/gnome-klotski";
+    changelog = "https://gitlab.gnome.org/GNOME/gnome-klotski/-/blob/${version}/NEWS?ref_type=tags";
     description = "Slide blocks to solve the puzzle";
     mainProgram = "gnome-klotski";
     maintainers = teams.gnome.members;
