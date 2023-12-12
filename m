From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: Add `meta.mainProgram`
Date: Tue, 12 Dec 2023 18:14:09 +0000
Message-ID: <273804.patch.eb2f1aa391fd@nixpkgs.nixlore.dev>
In-Reply-To: <273804@nixpkgs.nixlore.dev>
References: <273804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273804/commits/eb2f1aa391fd59f8013a83ad552bcc136f19630d
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `meta.mainProgram` attribute for use with `lib.getExe`.
---
 pkgs/applications/networking/remote/remmina/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 5aedd89cb68d..0fd2de49dac3 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     homepage = "https://gitlab.com/Remmina/Remmina";
     description = "Remote desktop client written in GTK";
+    mainProgram = "remmina";
     maintainers = with maintainers; [ bbigras melsigl ryantm ];
     platforms = platforms.linux ++ platforms.darwin;
   };
