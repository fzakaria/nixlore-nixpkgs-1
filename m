From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] maiko: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:28 +0000
Message-ID: <346488.patch.750af4423133@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/750af44231337cf905b192dd74545255627ed76c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/maiko/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/maiko/default.nix b/pkgs/applications/emulators/maiko/default.nix
index 27f2a38f77a0..924bd2db4855 100644
--- a/pkgs/applications/emulators/maiko/default.nix
+++ b/pkgs/applications/emulators/maiko/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Medley Interlisp virtual machine";
     homepage = "https://interlisp.org/";
+    changelog = "https://github.com/Interlisp/maiko/releases";
     license = licenses.mit;
     maintainers = with maintainers; [ ehmry ];
     inherit (xorg.libX11.meta) platforms;
