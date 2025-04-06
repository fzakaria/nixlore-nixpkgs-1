From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unibilium: add missing homepage
Date: Sun, 06 Apr 2025 14:40:00 +0000
Message-ID: <396570.patch.1f4837a96ae6@nixpkgs.nixlore.dev>
In-Reply-To: <396570@nixpkgs.nixlore.dev>
References: <396570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396570/commits/1f4837a96ae6225d7eb0e987192c691850111472
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unibilium/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unibilium/package.nix b/pkgs/by-name/un/unibilium/package.nix
index 597cea810c22..2932306e1a85 100644
--- a/pkgs/by-name/un/unibilium/package.nix
+++ b/pkgs/by-name/un/unibilium/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ ncurses ];
 
   meta = with lib; {
+    homepage = "https://github.com/neovim/unibilium";
     description = "Very basic terminfo library";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux ++ platforms.darwin;
