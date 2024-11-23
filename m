From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] signal-desktop: add myself to maintainers
Date: Sat, 23 Nov 2024 20:20:16 +0000
Message-ID: <358561.patch.952fdf02e57b@nixpkgs.nixlore.dev>
In-Reply-To: <358561@nixpkgs.nixlore.dev>
References: <358561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358561/commits/952fdf02e57b9a60515b25deae3f05f71159ab0d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9a39f9e79ce42430a9c5a7dfad230288551bcf7)
---
 pkgs/by-name/si/signal-desktop/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
index 98b056bedd3b..6bc272f996d6 100644
--- a/pkgs/by-name/si/signal-desktop/generic.nix
+++ b/pkgs/by-name/si/signal-desktop/generic.nix
@@ -271,6 +271,7 @@ stdenv.mkDerivation rec {
       bkchr
       teutat3s
       emily
+      Gliczy
     ];
     mainProgram = pname;
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
