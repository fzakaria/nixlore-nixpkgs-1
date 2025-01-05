From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenlive: add meta.mainProgram
Date: Sun, 05 Jan 2025 02:23:26 +0000
Message-ID: <371041.patch.7656fe1477c1@nixpkgs.nixlore.dev>
In-Reply-To: <371041@nixpkgs.nixlore.dev>
References: <371041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371041/commits/7656fe1477c1699bbd15eb8d82108a530e45b8fd
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdenlive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index b9a6e321531c..6bc08951f3cc 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -40,4 +40,6 @@ mkKdeDerivation {
   qtWrapperArgs = [
     "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
   ];
+
+  meta.mainProgram = "kdenlive";
 }
