From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] gnome-sound-recorder: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:24 +0000
Message-ID: <346488.patch.862485e8fa2f@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/862485e8fa2fe71bcfb8b7fabe8fff104c51907b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-sound-recorder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-sound-recorder/package.nix b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
index bd7bfdf9532a..059e30b7aacc 100644
--- a/pkgs/by-name/gn/gnome-sound-recorder/package.nix
+++ b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     description = "Simple and modern sound recorder";
     mainProgram = "gnome-sound-recorder";
     homepage = "https://gitlab.gnome.org/World/vocalis";
+    changelog = "https://gitlab.gnome.org/World/vocalis/-/blob/${version}/NEWS?ref_type=tags";
     license = licenses.gpl2Plus;
     maintainers = teams.gnome.members;
     platforms = platforms.linux;
