From: "Benoit de Chezelles" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jo: add meta.mainProgram
Date: Mon, 27 Nov 2023 15:43:40 +0000
Message-ID: <270436.patch.ec3fdf04ea3c@nixpkgs.nixlore.dev>
In-Reply-To: <270436@nixpkgs.nixlore.dev>
References: <270436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270436/commits/ec3fdf04ea3c8b0e7299844e33e471c260d2e0bd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb6d53c504407c878ae238b90a393eb23bc32b90)
---
 pkgs/development/tools/jo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/jo/default.nix b/pkgs/development/tools/jo/default.nix
index 4145fca812c9..06c4fa6477ff 100644
--- a/pkgs/development/tools/jo/default.nix
+++ b/pkgs/development/tools/jo/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A small utility to create JSON objects";
     homepage = "https://github.com/jpmens/jo";
+    mainProgram = "jo";
     license = licenses.gpl2Plus;
     maintainers = [maintainers.markus1189];
     platforms = platforms.all;
