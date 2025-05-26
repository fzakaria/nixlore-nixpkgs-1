From: =?utf-8?q?Ond=C5=99ej_Kvapil?= <git@viluon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] craftos-pc: add maintainer
Date: Mon, 26 May 2025 20:40:52 +0000
Message-ID: <411233.patch.6399b83042d3@nixpkgs.nixlore.dev>
In-Reply-To: <411233@nixpkgs.nixlore.dev>
References: <411233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411233/commits/6399b83042d36c70d801dc831bd054b0e33a688d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89c37a0096ce980cfff77680f3a9526a22baaa9b)
---
 pkgs/by-name/cr/craftos-pc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index dd30359091d1..8d0843d074de 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -116,6 +116,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       siraben
       tomodachi94
+      viluon
     ];
     mainProgram = "craftos";
   };
