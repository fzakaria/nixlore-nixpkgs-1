From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tenacity: add maintainer niklaskorz
Date: Wed, 02 Jul 2025 20:10:39 +0000
Message-ID: <421896.patch.aa1f0203701a@nixpkgs.nixlore.dev>
In-Reply-To: <421896@nixpkgs.nixlore.dev>
References: <421896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421896/commits/aa1f0203701ad325009ff082f8d9958d0ba4b1ec
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 31fb7c07b743..b00c4655146f 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -186,7 +186,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "tenacity";
     homepage = "https://tenacityaudio.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ irenes ];
+    maintainers = with lib.maintainers; [
+      irenes
+      niklaskorz
+    ];
     platforms = lib.platforms.unix;
   };
 })
