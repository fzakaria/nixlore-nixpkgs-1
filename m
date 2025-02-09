From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brlaser: Change maintainers
Date: Sun, 09 Feb 2025 10:30:27 +0000
Message-ID: <380593.patch.4d376f1f8c2c@nixpkgs.nixlore.dev>
In-Reply-To: <380593@nixpkgs.nixlore.dev>
References: <380593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380593/commits/4d376f1f8c2ccf7266875f78a20a9dc24419dbce
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlaser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index b7d5e8cf4488..2cc36dd9d4ed 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/Owl-Maintain/brlaser/releases/tag/v${version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ StijnDW ];
+    maintainers = with lib.maintainers; [ onny ];
   };
 }
