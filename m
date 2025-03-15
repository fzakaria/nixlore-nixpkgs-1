From: "Yury V. Zaytsev" <yury@shurup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mc: fix license (is gpl3+, not gpl2+)
Date: Sat, 15 Mar 2025 15:15:13 +0000
Message-ID: <390162.patch.d1321077d7e8@nixpkgs.nixlore.dev>
In-Reply-To: <390162@nixpkgs.nixlore.dev>
References: <390162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390162/commits/d1321077d7e8e0a169a697ebcf1a45c706e2527f
X-GitHub-Login: zyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/mc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
index 5c14489d7d82..4174e5bc82e7 100644
--- a/pkgs/applications/file-managers/mc/default.nix
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     description = "File Manager and User Shell for the GNU Project, known as Midnight Commander";
     downloadPage = "https://ftp.osuosl.org/pub/midnightcommander/";
     homepage = "https://midnight-commander.org";
-    license = licenses.gpl2Plus;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ sander ];
     platforms = with platforms; linux ++ darwin;
     mainProgram = "mc";
